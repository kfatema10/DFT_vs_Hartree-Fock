"""
Lab3starter_OptimizationAndFrequencies.py

This code uses Psi4 to perform a geometry optimization for TCBD isomers, and  
at the DFT (b3lyp/6-31G*) level, and then compute the vibrational frequencies.

This is a starter code for Lab3.

Origin CHE 525, S21 Problem Development
Author: Tom Allison, Ben Levine
"""
#%%
# Import modules =======================================================
import psi4
import numpy as np
import CHE525_Vib as vib
import pandas as pd

#%%
# Set up Psi4 ==========================================================

psi4.core.clean()
psi4.core.clean_options()
psi4.set_memory('4000 MB')  # Can make this much larger on Seawulf, each compute node has more than 100 GB RAM
psi4.set_num_threads(4)    # Can make this much larger on Seawulf, each compute node can support 28 threads.
                            # But it doesn't help much for small molecules...
psi4.core.set_output_file('TCBD.dat', False) #this command sets psi4's output to a file. Comment this line out if you want to see the output on the terminal.

#%%
# Define QC method to use and angles to scan ===========================

method = 'b3lyp-d3bj/cc-pvdz'

#%%
# Set up Z-matrix string and perform initial optimization ==============
TCBD_string= """
    c
 c   1 cc2     
 h    1 hc3         2 hcc3      
 c    2 cc4         1 ccc4          3 dih4   
cl    1 clc5        3 clch5         2 dih5   
 h    2 hc6         1 hcc6          3 dih6   
 c    4 cc7         2 ccc7          1 dih7   
cl    4 clc8        7 clcc8         2 dih8   
cl    7 clc9        4 clcc9         8 dih9   
cl    7 clc10       4 clcc10        8 dih10  
 
cc2=        1.335000
hc3=        1.089000
hcc3=       120.000
cc4=        1.500000
ccc4=       120.000
dih4=         0.000
clc5=       1.740000
clch5=      120.000
dih5=       180.000
hc6=        1.070000
hcc6=       120.000
dih6=       120.000
cc7=        1.335000
ccc7=       120.000
dih7=       180.000
clc8=       1.740000
clcc8=      120.000
dih8=       180.000
clc9=       1.740000
clcc9=      120.000
dih9=         0.000
clc10=      1.740000
clcc10=     120.000
dih10=      180.000"""

# Define molecule  
TCBD = psi4.geometry(TCBD_string)

# Run the geometry optimization 
E0, wfn0 = psi4.optimize(method, molecule = TCBD, return_wfn = True) # perform initial optimization

# This option will tell Psi4 that, upon calculating the frequencies, it 
# should output the a molden file that will include information so you can 
# visualize the normal modes.
psi4.set_options({"normal_modes_write": True})

# This options provides Psi4 with the name for the file.  (Psi4 will append
# some additional characters to the file name.) 
psi4.set_options({"writer_file_label": "tcbd-dft"})

# Compute the virbational frequencies. Note that Psi4 will remember the 
# last calculation that you did, and by default will start using that 
# (optimized) geometry.   
psi4.frequencies(method)

# Compute IR intensities using using CHE525_vib package
# It may be helpful to adjust the step size eps to make sure the results are
# stable with respect to eps, especially if you are getting strange numbers!
vib_results = vib.dipder(method, TCBD, eps = 0.01)

# Display results at terminal
print(vib_results['om'])
print(vib_results['IR_Intensity'])

# Save data fo file with Pandas. Very easy when you already have a Python dictionary!
df = pd.DataFrame(data = vib_results) # inialize DataFrame object using vib_results dictionary
df.to_csv('vib_results.csv') # Save .csv file with the data.



    
