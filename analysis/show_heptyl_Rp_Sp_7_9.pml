select checkR_S, resi 7+9 and resn HFA+HSC
select alkyl_7_9, checkR_S and (alkyl_chains_red or alkyl_chains_blue or alkyl_chains_connect1 or alkyl_chains_connect2)
select p_7_9, checkR_S and name P

# HFA: O1P links to the alkyl chain, so O2P is the P=O oxygen.
# HSC: O2P links to the alkyl chain, so O1P is the P=O oxygen.
# The  P=O oxygen is typed OG2P1 in the RTP.but pymol does not show double bond
select oxo_7_9, (checkR_S and resn HFA and name O2P) or (checkR_S and resn HSC and name O1P)
select sticks_7_9, alkyl_7_9 or p_7_9 or oxo_7_9

hide spheres, sticks_7_9
show sticks, sticks_7_9
valence 2, p_7_9, oxo_7_9
set_bond valence, 1, p_7_9, oxo_7_9
zoom sticks_7_9, 3

print([bond.order for bond in cmd.get_model("p_7_9 or oxo_7_9").bond])