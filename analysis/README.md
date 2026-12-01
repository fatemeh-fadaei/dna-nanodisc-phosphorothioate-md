Scripts used to analyze molecular dynamics simulations of DNA nanodiscs.

* [plot_temperature_pressure_density.ipynb](plot_temperature_pressure_density.ipynb)
Reads Temperature.xvg, Pressure.xvg, and Density.xvg and generates plots and basic statistics.

* [extract_modified_residues_pymol.pml](extract_modified_residues_pymol.pml)
PyMOL script that selects modified DNA residues and neighboring backbone atoms
and exports each residue as a MOL2 file for subsequent chirality verification.

* [check_chirality_modified_residues.ipynb](check_chirality_modified_residues.ipynb)
Reads MOL2 files extracted with PyMOL and checks stereochemistry
of modified phosphorothioate residues using RDKit and MDAnalysis.

* [gmx_pairdist_alkyl_lipid_distance.sh](gmx_pairdist_alkyl_lipid_distance.sh)
Bash script that generates GROMACS selection files and runs gmx pairdist
to calculate distances between alkyl-chain carbon atoms (C1L–C7L)
and lipid tail atoms in DMPC/DMTAP membranes.
Outputs XVG files for subsequent analysis.

* [analyze_alkyl_chain_lipid_distance.ipynb](analyze_alkyl_chain_lipid_distance.ipynb)
Reads gmx pairdist (`.xvg`) files for multiple alkyl-chain carbon atoms,
computes the mean minimum distance to lipid tails, and compares S and R
enantiomers. Generates a smoothed time-series plot suitable for publication.
* [show_heptyl_Rp_Sp_7_9.pml](show_heptyl_Rp_Sp_7_9.pml)
This shows the heptyl chains and P=O bonds as sticks for residue 7 (Sₚ) and residue 9 (Rₚ).

CGenFF uses `OG2P1` for the terminal P=O oxygen in trimethyl phosphate
(`SM158`, `O=P(OCH3)3`). The phosphorus is `PG0`, and the three ester
oxygens are `OG303`.
In our heptyl-modified DNA, the terminal oxygen is `O2P` in the HF
variants and `O1P` in the HS variants. It is typed `OG2P1` in both.
[Reference: CGenFF topology file (search for `SM158`)](https://www.charmm-gui.org/?doc=open_toppar&filename=top_all36_cgenff.rtf)


* [remove_clashing_lipids_mdanalysis.ipynb](remove_clashing_lipids_mdanalysis.ipynb)
  The script uses MDAnalysis to remove entire DMPC or DMTAP molecules if any of their atoms is less than 2.3 Å from a DNA base or sugar-ring atom.
