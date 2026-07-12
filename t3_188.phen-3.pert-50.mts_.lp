pv_apaf1, nv_apaf1.
nv_apaf1 :- nv_external_activator.
pv_apaf1 :- pv_external_activator.
pv_apaf1_cycs, nv_apaf1_cycs.
nv_apaf1_cycs :- nv_apaf1, nv_cycscytoplasm.
pv_apaf1_cycs :- pv_apaf1.
pv_apaf1_cycs :- pv_cycscytoplasm.
pv_apaf1gene, nv_apaf1gene.
nv_apaf1gene :- nv_tp53nucleus.
pv_apaf1gene :- pv_tp53nucleus.
pv_atf2, nv_atf2.
nv_atf2 :- nv_external_activator.
pv_atf2 :- pv_external_activator.
pv_apoptosis, nv_apoptosis.
nv_apoptosis :- nv_dna_fragmentation.
nv_apoptosis :- nv_inactive_dna_repair.
nv_apoptosis :- nv_cell_shrinkage.
nv_apoptosis :- nv_inactivation_of_protein_synthesis.
pv_apoptosis :- pv_dna_fragmentation, pv_inactive_dna_repair, pv_cell_shrinkage, pv_inactivation_of_protein_synthesis.
pv_apoptosome, nv_apoptosome.
nv_apoptosome :- nv_apaf1_cycs, nv_casp9.
pv_apoptosome :- pv_apaf1_cycs.
pv_apoptosome :- pv_casp9.
pv_bad, nv_bad.
aux_0_0 :- npp_v_bad.
aux_0_0 :- nv_mitochondrial_activator.
nv_bad :- ppn_v_bad, aux_0_0.
pv_bad :- npn_v_bad.
pv_bad :- ppp_v_bad, pv_mitochondrial_activator.
pv_bag4, nv_bag4.
nv_bag4 :- nv_external_activator.
nv_bag4 :- nv_tnf_bag4_tnfrsf1a.
pv_bag4 :- pv_external_activator, pv_tnf_bag4_tnfrsf1a.
pv_bag4_tnfrsf1a, nv_bag4_tnfrsf1a.
aux_0_1 :- npp_v_bag4_tnfrsf1a.
aux_0_1 :- nv_bag4, nv_tnfrsf1a.
nv_bag4_tnfrsf1a :- ppn_v_bag4_tnfrsf1a, aux_0_1.
pv_bag4_tnfrsf1a :- npn_v_bag4_tnfrsf1a.
aux_0_2 :- pv_bag4.
aux_0_2 :- pv_tnfrsf1a.
pv_bag4_tnfrsf1a :- ppp_v_bag4_tnfrsf1a, aux_0_2.
pv_bak1, nv_bak1.
nv_bak1 :- nv_mitochondrial_activator.
pv_bak1 :- pv_mitochondrial_activator.
pv_bak1gene, nv_bak1gene.
nv_bak1gene :- nv_irf5_irf5nucleus.
pv_bak1gene :- pv_irf5_irf5nucleus.
pv_bax, nv_bax.
aux_0_3 :- nv_mitochondrial_activator.
aux_0_3 :- npp_v_bax.
nv_bax :- ppn_v_bax, aux_0_3.
pv_bax :- npn_v_bax.
pv_bax :- pv_mitochondrial_activator, ppp_v_bax.
pv_bbc3gene, nv_bbc3gene.
nv_bbc3gene :- nv_tp53nucleus.
pv_bbc3gene :- pv_tp53nucleus.
pv_bcl2, nv_bcl2.
nv_bcl2 :- nv_mitochondrial_activator.
pv_bcl2 :- pv_mitochondrial_activator.
pv_bcl2a1, nv_bcl2a1.
aux_0_4 :- npp_v_bcl2a1.
aux_0_4 :- nv_relap65_nfbk1p50nucleus.
nv_bcl2a1 :- ppn_v_bcl2a1, aux_0_4.
pv_bcl2a1 :- npn_v_bcl2a1.
pv_bcl2a1 :- ppp_v_bcl2a1, pv_relap65_nfbk1p50nucleus.
pv_bcl2a1gene, nv_bcl2a1gene.
nv_bcl2a1gene :- nv_relap65_nfbk1p50nucleus.
pv_bcl2a1gene :- pv_relap65_nfbk1p50nucleus.
pv_bcl2l1_bad, nv_bcl2l1_bad.
nv_bcl2l1_bad :- nv_bad, nv_bcl2l1mitochondria.
pv_bcl2l1_bad :- pv_bad.
pv_bcl2l1_bad :- pv_bcl2l1mitochondria.
pv_bcl2l1gene, nv_bcl2l1gene.
aux_0_5 :- nv_relap65_nfbk1p50nucleus.
aux_0_5 :- npp_v_bcl2l1gene.
nv_bcl2l1gene :- ppn_v_bcl2l1gene, aux_0_5.
pv_bcl2l1gene :- npn_v_bcl2l1gene.
pv_bcl2l1gene :- pv_relap65_nfbk1p50nucleus, ppp_v_bcl2l1gene.
pv_bcl2l1mitochondria, nv_bcl2l1mitochondria.
nv_bcl2l1mitochondria :- nv_mitochondrial_activator.
pv_bcl2l1mitochondria :- pv_mitochondrial_activator.
pv_bcl2_bax, nv_bcl2_bax.
nv_bcl2_bax :- nv_bax, nv_bcl2.
pv_bcl2_bax :- pv_bax.
pv_bcl2_bax :- pv_bcl2.
pv_bcl3, nv_bcl3.
nv_bcl3 :- nv_external_activator.
pv_bcl3 :- pv_external_activator.
pv_bcl3_nfkb2p52_nfkb2p52, nv_bcl3_nfkb2p52_nfkb2p52.
nv_bcl3_nfkb2p52_nfkb2p52 :- nv_bcl3, nv_nfkb2p52_nfkb2p52nucleus.
pv_bcl3_nfkb2p52_nfkb2p52 :- pv_bcl3.
pv_bcl3_nfkb2p52_nfkb2p52 :- pv_nfkb2p52_nfkb2p52nucleus.
pv_bid, nv_bid.
nv_bid :- nv_external_activator.
pv_bid :- pv_external_activator.
pv_birc2, nv_birc2.
aux_0_6 :- nv_external_activator.
aux_0_6 :- npp_v_birc2.
nv_birc2 :- ppn_v_birc2, aux_0_6.
pv_birc2 :- npn_v_birc2.
pv_birc2 :- pv_external_activator, ppp_v_birc2.
pv_birc3gene, nv_birc3gene.
nv_birc3gene :- nv_relap65_nfbk1p50nucleus.
pv_birc3gene :- pv_relap65_nfbk1p50nucleus.
pv_birc4cytoplasm, nv_birc4cytoplasm.
nv_birc4cytoplasm :- pv_diablocytoplasm, pv_htra2cytoplasm.
pv_birc4cytoplasm :- nv_diablocytoplasm.
pv_birc4cytoplasm :- nv_htra2cytoplasm.
pv_birc4gene, nv_birc4gene.
nv_birc4gene :- nv_relap65_nfbk1p50nucleus.
pv_birc4gene :- pv_relap65_nfbk1p50nucleus.
pv_bacteria, nv_bacteria.
nv_bacteria :- nv_bacteria.
pv_bacteria :- pv_bacteria.
pv_casp1, nv_casp1.
nv_casp1 :- nv_procasp1, nv_casp4.
pv_casp1 :- pv_procasp1.
pv_casp1 :- pv_casp4.
pv_casp10, nv_casp10.
aux_0_7 :- npp_v_casp10.
aux_0_7 :- nv_procasp10, nv_tnf_tnfrsf1a_fadd_tradd.
nv_casp10 :- ppn_v_casp10, aux_0_7.
pv_casp10 :- npn_v_casp10.
aux_0_8 :- pv_procasp10.
aux_0_8 :- pv_tnf_tnfrsf1a_fadd_tradd.
pv_casp10 :- ppp_v_casp10, aux_0_8.
pv_casp2, nv_casp2.
aux_0_9 :- npp_v_casp2.
aux_0_9 :- nv_procasp2, nv_fragmented_dnacytoplasm.
nv_casp2 :- ppn_v_casp2, aux_0_9.
pv_casp2 :- npn_v_casp2.
aux_0_10 :- pv_procasp2.
aux_0_10 :- pv_fragmented_dnacytoplasm.
pv_casp2 :- ppp_v_casp2, aux_0_10.
pv_casp3_activator, nv_casp3_activator.
nv_casp3_activator :- nv_casp3_activator.
pv_casp3_activator :- pv_casp3_activator.
pv_casp3cytoplasm, nv_casp3cytoplasm.
aux_0_11 :- nv_apoptosome.
aux_0_11 :- nv_casp4.
aux_0_11 :- nv_casp8.
nv_casp3cytoplasm :- nv_procasp3, aux_0_11.
pv_casp3cytoplasm :- pv_procasp3.
pv_casp3cytoplasm :- pv_apoptosome, pv_casp4, pv_casp8.
pv_casp3gene, nv_casp3gene.
nv_casp3gene :- nv_irf5_irf5nucleus.
nv_casp3gene :- nv_casp3cytoplasm.
pv_casp3gene :- pv_irf5_irf5nucleus, pv_casp3cytoplasm.
pv_casp3nucleus, nv_casp3nucleus.
nv_casp3nucleus :- nv_casp3cytoplasm.
pv_casp3nucleus :- pv_casp3cytoplasm.
pv_casp4, nv_casp4.
nv_casp4 :- nv_procasp4.
pv_casp4 :- pv_procasp4.
pv_casp6_activator, nv_casp6_activator.
nv_casp6_activator :- nv_casp6_activator.
pv_casp6_activator :- pv_casp6_activator.
pv_casp6cytoplasm, nv_casp6cytoplasm.
nv_casp6cytoplasm :- nv_casp9, nv_procasp6.
pv_casp6cytoplasm :- pv_casp9.
pv_casp6cytoplasm :- pv_procasp6.
pv_casp6nucleus, nv_casp6nucleus.
nv_casp6nucleus :- nv_casp6cytoplasm.
pv_casp6nucleus :- pv_casp6cytoplasm.
pv_casp7_activator, nv_casp7_activator.
nv_casp7_activator :- nv_casp7_activator.
pv_casp7_activator :- pv_casp7_activator.
pv_casp7cytoplasm, nv_casp7cytoplasm.
aux_0_12 :- nv_apoptosome.
aux_0_12 :- nv_casp10.
aux_0_12 :- nv_casp8.
nv_casp7cytoplasm :- nv_procasp7, aux_0_12.
pv_casp7cytoplasm :- pv_procasp7.
pv_casp7cytoplasm :- pv_apoptosome, pv_casp10, pv_casp8.
pv_casp7nucleus, nv_casp7nucleus.
nv_casp7nucleus :- nv_casp7cytoplasm.
pv_casp7nucleus :- pv_casp7cytoplasm.
pv_casp8, nv_casp8.
aux_0_13 :- npp_v_casp8.
aux_0_14 :- nv_tnfsf10_tnfsf10b_fadd.
aux_0_14 :- nv_faslg_fas_fadd_faf1_daxx.
aux_0_14 :- nv_faslg_fas_fadd_faf1_daxx_cflar.
aux_0_14 :- nv_tnfsf10_tnfrsf10a_fadd.
aux_0_13 :- nv_procasp8, aux_0_14.
nv_casp8 :- ppn_v_casp8, aux_0_13.
pv_casp8 :- npn_v_casp8.
aux_0_15 :- pv_procasp8.
aux_0_15 :- pv_tnfsf10_tnfsf10b_fadd, pv_faslg_fas_fadd_faf1_daxx, pv_faslg_fas_fadd_faf1_daxx_cflar, pv_tnfsf10_tnfrsf10a_fadd.
pv_casp8 :- ppp_v_casp8, aux_0_15.
pv_casp9, nv_casp9.
nv_casp9 :- nv_casp6_activator.
pv_casp9 :- pv_casp6_activator.
pv_cbp, nv_cbp.
nv_cbp :- nv_ep300, nv_crebbp.
pv_cbp :- pv_ep300.
pv_cbp :- pv_crebbp.
pv_ccl5gene, nv_ccl5gene.
nv_ccl5gene :- nv_irf1_irf1nucleus.
pv_ccl5gene :- pv_irf1_irf1nucleus.
pv_cd40, nv_cd40.
nv_cd40 :- nv_external_activator.
pv_cd40 :- pv_external_activator.
pv_cd40lg, nv_cd40lg.
nv_cd40lg :- nv_cd40lg.
pv_cd40lg :- pv_cd40lg.
pv_cd40_cd40lg, nv_cd40_cd40lg.
nv_cd40_cd40lg :- nv_cd40, nv_cd40lg.
pv_cd40_cd40lg :- pv_cd40.
pv_cd40_cd40lg :- pv_cd40lg.
pv_cd40_cd40lg_traf3, nv_cd40_cd40lg_traf3.
nv_cd40_cd40lg_traf3 :- nv_cd40_cd40lg, nv_traf3.
pv_cd40_cd40lg_traf3 :- pv_cd40_cd40lg.
pv_cd40_cd40lg_traf3 :- pv_traf3.
pv_cflar, nv_cflar.
nv_cflar :- nv_external_activator.
pv_cflar :- pv_external_activator.
pv_cflargene, nv_cflargene.
aux_0_16 :- nv_relap65_nfbk1p50nucleus.
aux_0_16 :- npp_v_cflargene.
nv_cflargene :- ppn_v_cflargene, aux_0_16.
pv_cflargene :- npn_v_cflargene.
pv_cflargene :- pv_relap65_nfbk1p50nucleus, ppp_v_cflargene.
pv_chuk, nv_chuk.
nv_chuk :- nv_external_activator.
pv_chuk :- pv_external_activator.
pv_chuk_chuk, nv_chuk_chuk.
nv_chuk_chuk :- nv_chuk, nv_map3k14.
pv_chuk_chuk :- pv_chuk.
pv_chuk_chuk :- pv_map3k14.
pv_ciitagene, nv_ciitagene.
nv_ciitagene :- nv_irf1_irf1nucleus.
nv_ciitagene :- nv_irf2.
pv_ciitagene :- pv_irf1_irf1nucleus, pv_irf2.
pv_ckii, nv_ckii.
nv_ckii :- nv_irf1_irf1_activator.
pv_ckii :- pv_irf1_irf1_activator.
pv_crebbp, nv_crebbp.
aux_0_17 :- nv_external_activator.
aux_0_17 :- npp_v_crebbp.
nv_crebbp :- ppn_v_crebbp, aux_0_17.
pv_crebbp :- npn_v_crebbp.
pv_crebbp :- pv_external_activator, ppp_v_crebbp.
pv_cxcl10gene, nv_cxcl10gene.
aux_0_18 :- npp_v_cxcl10gene.
aux_0_18 :- nv_isgf3nucleus.
aux_0_19 :- nv_irf3_irf7nucleus.
aux_0_19 :- nv_irf3_irf3nucleus.
aux_0_18 :- nv_cbp, aux_0_19.
nv_cxcl10gene :- ppn_v_cxcl10gene, aux_0_18.
pv_cxcl10gene :- npn_v_cxcl10gene.
aux_0_20 :- pv_cbp.
aux_0_20 :- pv_irf3_irf7nucleus, pv_irf3_irf3nucleus.
pv_cxcl10gene :- ppp_v_cxcl10gene, pv_isgf3nucleus, aux_0_20.
pv_cxcl11gene, nv_cxcl11gene.
nv_cxcl11gene :- nv_irf5_irf5nucleus.
pv_cxcl11gene :- pv_irf5_irf5nucleus.
pv_cxcl9gene, nv_cxcl9gene.
nv_cxcl9gene :- nv_stat1_stat1nucleus_p2.
pv_cxcl9gene :- pv_stat1_stat1nucleus_p2.
pv_cybbgene, nv_cybbgene.
nv_cybbgene :- nv_irf8, nv_spi1.
pv_cybbgene :- pv_irf8.
pv_cybbgene :- pv_spi1.
pv_cycscytoplasm, nv_cycscytoplasm.
aux_0_21 :- nv_bak1.
aux_0_21 :- nv_bax.
aux_0_21 :- nv_tbid.
nv_cycscytoplasm :- nv_cycsmytochondria, aux_0_21.
pv_cycscytoplasm :- pv_cycsmytochondria.
pv_cycscytoplasm :- pv_bak1, pv_bax, pv_tbid.
pv_cycsmytochondria, nv_cycsmytochondria.
nv_cycsmytochondria :- nv_mitochondrial_activator.
pv_cycsmytochondria :- pv_mitochondrial_activator.
pv_cell_shrinkage, nv_cell_shrinkage.
nv_cell_shrinkage :- nv_cgas2.
nv_cell_shrinkage :- nv_clmna.
pv_cell_shrinkage :- pv_cgas2, pv_clmna.
pv_daxx, nv_daxx.
nv_daxx :- nv_external_activator.
pv_daxx :- pv_external_activator.
pv_dffa, nv_dffa.
nv_dffa :- nv_external_activator.
pv_dffa :- pv_external_activator.
pv_diablocytoplasm, nv_diablocytoplasm.
nv_diablocytoplasm :- nv_diablomitochondria, aux_0_21.
pv_diablocytoplasm :- pv_diablomitochondria.
pv_diablocytoplasm :- pv_bak1, pv_bax, pv_tbid.
pv_diablomitochondria, nv_diablomitochondria.
aux_0_22 :- nv_mitochondrial_activator.
aux_0_22 :- npp_v_diablomitochondria.
nv_diablomitochondria :- ppn_v_diablomitochondria, aux_0_22.
pv_diablomitochondria :- npn_v_diablomitochondria.
pv_diablomitochondria :- pv_mitochondrial_activator, ppp_v_diablomitochondria.
pv_dna, nv_dna.
aux_0_23 :- nv_external_activator.
aux_0_23 :- npp_v_dna.
nv_dna :- ppn_v_dna, aux_0_23.
pv_dna :- npn_v_dna.
pv_dna :- pv_external_activator, ppp_v_dna.
pv_dna_fragmentation, nv_dna_fragmentation.
nv_dna_fragmentation :- nv_fragmented_dnanucleus.
nv_dna_fragmentation :- nv_idffa.
pv_dna_fragmentation :- pv_fragmented_dnanucleus, pv_idffa.
pv_diacyl_lipopeptides, nv_diacyl_lipopeptides.
nv_diacyl_lipopeptides :- nv_bacteria.
pv_diacyl_lipopeptides :- pv_bacteria.
pv_eif2ak2_prkra, nv_eif2ak2_prkra.
nv_eif2ak2_prkra :- nv_eif2ak2cytoplasm, nv_prkra.
pv_eif2ak2_prkra :- pv_eif2ak2cytoplasm.
pv_eif2ak2_prkra :- pv_prkra.
pv_eif2ak2cytoplasm, nv_eif2ak2cytoplasm.
nv_eif2ak2cytoplasm :- nv_dsrna.
pv_eif2ak2cytoplasm :- pv_dsrna.
pv_eif2ak2gene, nv_eif2ak2gene.
nv_eif2ak2gene :- nv_irf1_irf1nucleus.
nv_eif2ak2gene :- nv_isgf3nucleus.
pv_eif2ak2gene :- pv_irf1_irf1nucleus, pv_isgf3nucleus.
pv_eif2s1, nv_eif2s1.
nv_eif2s1 :- nv_eif2ak2gene.
pv_eif2s1 :- pv_eif2ak2gene.
pv_endogcytoplasm, nv_endogcytoplasm.
aux_0_24 :- npp_v_endogcytoplasm.
aux_0_24 :- nv_tbid, nv_endogmitochondria.
nv_endogcytoplasm :- ppn_v_endogcytoplasm, aux_0_24.
pv_endogcytoplasm :- npn_v_endogcytoplasm.
aux_0_25 :- pv_tbid.
aux_0_25 :- pv_endogmitochondria.
pv_endogcytoplasm :- ppp_v_endogcytoplasm, aux_0_25.
pv_endogmitochondria, nv_endogmitochondria.
nv_endogmitochondria :- nv_mitochondrial_activator.
pv_endogmitochondria :- pv_mitochondrial_activator.
pv_endognucleus, nv_endognucleus.
aux_0_26 :- nv_endogcytoplasm.
aux_0_26 :- npp_v_endognucleus.
nv_endognucleus :- ppn_v_endognucleus, aux_0_26.
pv_endognucleus :- npn_v_endognucleus.
pv_endognucleus :- pv_endogcytoplasm, ppp_v_endognucleus.
pv_ep300, nv_ep300.
nv_ep300 :- nv_external_activator.
pv_ep300 :- pv_external_activator.
pv_external_activator, nv_external_activator.
nv_external_activator :- nv_external_activator.
pv_external_activator :- pv_external_activator.
pv_fadd, nv_fadd.
nv_fadd :- nv_external_activator.
pv_fadd :- pv_external_activator.
pv_faf1, nv_faf1.
nv_faf1 :- nv_external_activator.
pv_faf1 :- pv_external_activator.
pv_fas, nv_fas.
nv_fas :- nv_external_activator.
pv_fas :- pv_external_activator.
pv_faslg, nv_faslg.
nv_faslg :- nv_faslg.
pv_faslg :- pv_faslg.
pv_faslg_fas, nv_faslg_fas.
nv_faslg_fas :- nv_fas, nv_faslg.
pv_faslg_fas :- pv_fas.
pv_faslg_fas :- pv_faslg.
pv_faslg_fas_fadd_faf1_daxx, nv_faslg_fas_fadd_faf1_daxx.
aux_0_27 :- npp_v_faslg_fas_fadd_faf1_daxx.
aux_0_27 :- nv_daxx, nv_fadd, nv_faf1, nv_faslg_fas.
nv_faslg_fas_fadd_faf1_daxx :- ppn_v_faslg_fas_fadd_faf1_daxx, aux_0_27.
pv_faslg_fas_fadd_faf1_daxx :- npn_v_faslg_fas_fadd_faf1_daxx.
aux_0_28 :- pv_daxx.
aux_0_28 :- pv_fadd.
aux_0_28 :- pv_faf1.
aux_0_28 :- pv_faslg_fas.
pv_faslg_fas_fadd_faf1_daxx :- ppp_v_faslg_fas_fadd_faf1_daxx, aux_0_28.
pv_faslg_fas_fadd_faf1_daxx_cflar, nv_faslg_fas_fadd_faf1_daxx_cflar.
nv_faslg_fas_fadd_faf1_daxx_cflar :- nv_faslg_fas_fadd_faf1_daxx, nv_cflar.
pv_faslg_fas_fadd_faf1_daxx_cflar :- pv_faslg_fas_fadd_faf1_daxx.
pv_faslg_fas_fadd_faf1_daxx_cflar :- pv_cflar.
pv_faslggene, nv_faslggene.
nv_faslggene :- nv_tp53nucleus.
nv_faslggene :- nv_irf1_irf1nucleus.
pv_faslggene :- pv_tp53nucleus, pv_irf1_irf1nucleus.
pv_fasgene, nv_fasgene.
aux_0_29 :- nv_relap65_nfbk1p50nucleus.
aux_0_29 :- npp_v_fasgene.
nv_fasgene :- ppn_v_fasgene, aux_0_29.
pv_fasgene :- npn_v_fasgene.
pv_fasgene :- pv_relap65_nfbk1p50nucleus, ppp_v_fasgene.
pv_flagellin, nv_flagellin.
nv_flagellin :- nv_bacteria.
pv_flagellin :- pv_bacteria.
pv_fragmented_dnacytoplasm, nv_fragmented_dnacytoplasm.
nv_fragmented_dnacytoplasm :- nv_dna_fragmentation.
pv_fragmented_dnacytoplasm :- pv_dna_fragmentation.
pv_fragmented_dnanucleus, nv_fragmented_dnanucleus.
aux_0_30 :- nv_endognucleus.
aux_0_30 :- nv_pdcd8nucleus.
nv_fragmented_dnanucleus :- nv_dna, aux_0_30.
pv_fragmented_dnanucleus :- pv_dna.
pv_fragmented_dnanucleus :- pv_endognucleus, pv_pdcd8nucleus.
pv_g1p2gene, nv_g1p2gene.
nv_g1p2gene :- nv_isgf3nucleus.
nv_g1p2gene :- nv_irf2, nv_irf8, nv_spi1, nv_irf4.
nv_g1p2gene :- nv_cbp, aux_0_19.
nv_g1p2gene :- nv_irf1_irf1nucleus, nv_irf8, nv_spi1, nv_irf4.
aux_0_31 :- pv_irf2.
aux_0_31 :- pv_irf8.
aux_0_31 :- pv_spi1.
aux_0_31 :- pv_irf4.
aux_0_32 :- pv_irf1_irf1nucleus.
aux_0_32 :- pv_irf8.
aux_0_32 :- pv_spi1.
aux_0_32 :- pv_irf4.
pv_g1p2gene :- pv_isgf3nucleus, aux_0_31, aux_0_20, aux_0_32.
pv_g1p3gene, nv_g1p3gene.
nv_g1p3gene :- nv_irf8.
pv_g1p3gene :- pv_irf8.
pv_gas2, nv_gas2.
nv_gas2 :- nv_external_activator.
pv_gas2 :- pv_external_activator.
pv_gbp1gene, nv_gbp1gene.
nv_gbp1gene :- nv_irf1_irf1nucleus.
nv_gbp1gene :- nv_irf2.
pv_gbp1gene :- pv_irf1_irf1nucleus, pv_irf2.
pv_hist2h4gene, nv_hist2h4gene.
nv_hist2h4gene :- nv_irf1_irf1nucleus.
nv_hist2h4gene :- nv_irf2.
pv_hist2h4gene :- pv_irf1_irf1nucleus, pv_irf2.
pv_hla_bgene, nv_hla_bgene.
nv_hla_bgene :- nv_irf8.
pv_hla_bgene :- pv_irf8.
pv_hspa1a, nv_hspa1a.
nv_hspa1a :- nv_external_activator.
pv_hspa1a :- pv_external_activator.
pv_htra2cytoplasm, nv_htra2cytoplasm.
nv_htra2cytoplasm :- nv_tbid, nv_htra2mitochondria.
pv_htra2cytoplasm :- pv_tbid.
pv_htra2cytoplasm :- pv_htra2mitochondria.
pv_htra2mitochondria, nv_htra2mitochondria.
aux_0_33 :- nv_mitochondrial_activator.
aux_0_33 :- npp_v_htra2mitochondria.
nv_htra2mitochondria :- ppn_v_htra2mitochondria, aux_0_33.
pv_htra2mitochondria :- npn_v_htra2mitochondria.
pv_htra2mitochondria :- pv_mitochondrial_activator, ppp_v_htra2mitochondria.
pv_icam1gene, nv_icam1gene.
nv_icam1gene :- nv_stat1_stat1nucleus_p2.
pv_icam1gene :- pv_stat1_stat1nucleus_p2.
pv_idffa, nv_idffa.
nv_idffa :- nv_casp3nucleus, nv_dffa.
pv_idffa :- pv_casp3nucleus.
pv_idffa :- pv_dffa.
pv_ier3gene, nv_ier3gene.
nv_ier3gene :- nv_relap65_nfbk1p50nucleus.
pv_ier3gene :- pv_relap65_nfbk1p50nucleus.
pv_ifit1gene, nv_ifit1gene.
nv_ifit1gene :- nv_irf5_irf5nucleus.
pv_ifit1gene :- pv_irf5_irf5nucleus.
pv_ifit2gene, nv_ifit2gene.
nv_ifit2gene :- nv_isgf3nucleus.
nv_ifit2gene :- nv_cbp, aux_0_19.
pv_ifit2gene :- pv_isgf3nucleus, aux_0_20.
pv_ifna, nv_ifna.
nv_ifna :- nv_ifna.
pv_ifna :- pv_ifna.
pv_ifnar, nv_ifnar.
nv_ifnar :- nv_ifna, nv_tyk2, nv_ifnar1, nv_ifnar2, nv_jak1.
nv_ifnar :- nv_tyk2, nv_ifnar1, nv_ifnar2, nv_jak1, nv_ifnb1.
aux_0_34 :- pv_ifna.
aux_0_34 :- pv_tyk2.
aux_0_34 :- pv_ifnar1.
aux_0_34 :- pv_ifnar2.
aux_0_34 :- pv_jak1.
aux_0_35 :- pv_tyk2.
aux_0_35 :- pv_ifnar1.
aux_0_35 :- pv_ifnar2.
aux_0_35 :- pv_jak1.
aux_0_35 :- pv_ifnb1.
pv_ifnar :- aux_0_34, aux_0_35.
pv_ifnar1, nv_ifnar1.
aux_0_36 :- nv_external_activator.
aux_0_36 :- npp_v_ifnar1.
nv_ifnar1 :- ppn_v_ifnar1, aux_0_36.
pv_ifnar1 :- npn_v_ifnar1.
pv_ifnar1 :- pv_external_activator, ppp_v_ifnar1.
pv_ifnar2, nv_ifnar2.
nv_ifnar2 :- nv_external_activator.
pv_ifnar2 :- pv_external_activator.
pv_ifna_ifna, nv_ifna_ifna.
nv_ifna_ifna :- nv_ifna.
pv_ifna_ifna :- pv_ifna.
pv_ifnagene, nv_ifnagene.
nv_ifnagene :- nv_irf5_irf5nucleus.
nv_ifnagene :- nv_irf1_irf1nucleus.
nv_ifnagene :- nv_isgf3nucleus.
nv_ifnagene :- nv_irf3_irf7nucleus.
nv_ifnagene :- nv_irf3_irf3nucleus.
nv_ifnagene :- nv_irf7_irf7nucleus.
nv_ifnagene :- nv_irf3_irf5nucleus.
nv_ifnagene :- nv_stat1_stat1_irf9nucleus.
pv_ifnagene :- pv_irf5_irf5nucleus, pv_irf1_irf1nucleus, pv_isgf3nucleus, pv_irf3_irf7nucleus, pv_irf3_irf3nucleus, pv_irf7_irf7nucleus, pv_irf3_irf5nucleus, pv_stat1_stat1_irf9nucleus.
pv_ifnb1, nv_ifnb1.
nv_ifnb1 :- nv_ifnb1.
pv_ifnb1 :- pv_ifnb1.
pv_ifnb1_ifnb1, nv_ifnb1_ifnb1.
nv_ifnb1_ifnb1 :- nv_ifnb1.
pv_ifnb1_ifnb1 :- pv_ifnb1.
pv_ifnb1gene, nv_ifnb1gene.
nv_ifnb1gene :- nv_irf5_irf5nucleus.
nv_ifnb1gene :- nv_irf1_irf1nucleus.
nv_ifnb1gene :- nv_isgf3nucleus.
nv_ifnb1gene :- nv_irf3_irf3nucleus.
nv_ifnb1gene :- nv_stat1_stat1nucleus_p2.
pv_ifnb1gene :- pv_irf5_irf5nucleus, pv_irf1_irf1nucleus, pv_isgf3nucleus, pv_irf3_irf3nucleus, pv_stat1_stat1nucleus_p2.
pv_ifng, nv_ifng.
nv_ifng :- nv_ifng.
pv_ifng :- pv_ifng.
pv_ifngr, nv_ifngr.
aux_0_37 :- npp_v_ifngr.
aux_0_37 :- nv_ifng, nv_ifngr2, nv_jak2, nv_ifngr1.
nv_ifngr :- ppn_v_ifngr, aux_0_37.
pv_ifngr :- npn_v_ifngr.
aux_0_38 :- pv_ifng.
aux_0_38 :- pv_ifngr2.
aux_0_38 :- pv_jak2.
aux_0_38 :- pv_ifngr1.
pv_ifngr :- ppp_v_ifngr, aux_0_38.
pv_ifngr1, nv_ifngr1.
nv_ifngr1 :- nv_external_activator.
pv_ifngr1 :- pv_external_activator.
pv_ifngr2, nv_ifngr2.
nv_ifngr2 :- nv_external_activator.
pv_ifngr2 :- pv_external_activator.
pv_ifr5gene, nv_ifr5gene.
nv_ifr5gene :- nv_tp53nucleus.
nv_ifr5gene :- nv_stat1_stat1_irf9nucleus.
pv_ifr5gene :- pv_tp53nucleus, pv_stat1_stat1_irf9nucleus.
pv_ikbkb, nv_ikbkb.
nv_ikbkb :- nv_external_activator.
pv_ikbkb :- pv_external_activator.
pv_ikbke, nv_ikbke.
aux_0_39 :- nv_external_activator.
aux_0_39 :- npp_v_ikbke.
nv_ikbke :- ppn_v_ikbke, aux_0_39.
pv_ikbke :- npn_v_ikbke.
pv_ikbke :- pv_external_activator, ppp_v_ikbke.
pv_ikbke_tbk1, nv_ikbke_tbk1.
nv_ikbke_tbk1 :- nv_ikbke, nv_tlr4_ticam1_ticam2, nv_tbk1.
pv_ikbke_tbk1 :- pv_ikbke.
pv_ikbke_tbk1 :- pv_tlr4_ticam1_ticam2.
pv_ikbke_tbk1 :- pv_tbk1.
pv_ikbkg, nv_ikbkg.
nv_ikbkg :- nv_external_activator.
pv_ikbkg :- pv_external_activator.
pv_ikbkg_chuk_ikbkb, nv_ikbkg_chuk_ikbkb.
nv_ikbkg_chuk_ikbkb :- nv_chuk, nv_ikbkb, nv_ikbkg, nv_tlr3_ticam1_ticam2_ripk1_ripk3.
nv_ikbkg_chuk_ikbkb :- nv_chuk, nv_ikbkb, nv_ikbkg, nv_map3k7ip1_map3k7ip2_map3k7.
aux_0_40 :- pv_chuk.
aux_0_40 :- pv_ikbkb.
aux_0_40 :- pv_ikbkg.
aux_0_40 :- pv_tlr3_ticam1_ticam2_ripk1_ripk3.
aux_0_41 :- pv_chuk.
aux_0_41 :- pv_ikbkb.
aux_0_41 :- pv_ikbkg.
aux_0_41 :- pv_map3k7ip1_map3k7ip2_map3k7.
pv_ikbkg_chuk_ikbkb :- aux_0_40, aux_0_41.
pv_il12bgene, nv_il12bgene.
nv_il12bgene :- nv_irf1_irf1nucleus.
pv_il12bgene :- pv_irf1_irf1nucleus.
pv_il15gene, nv_il15gene.
nv_il15gene :- nv_irf1_irf1nucleus.
pv_il15gene :- pv_irf1_irf1nucleus.
pv_il1bgene, nv_il1bgene.
aux_0_42 :- npp_v_il1bgene.
aux_0_42 :- nv_irf8, nv_spi1.
nv_il1bgene :- ppn_v_il1bgene, aux_0_42.
pv_il1bgene :- npn_v_il1bgene.
aux_0_43 :- pv_irf8.
aux_0_43 :- pv_spi1.
pv_il1bgene :- ppp_v_il1bgene, aux_0_43.
pv_il1r1, nv_il1r1.
nv_il1r1 :- nv_external_activator.
pv_il1r1 :- pv_external_activator.
pv_ilib, nv_ilib.
nv_ilib :- nv_ilib.
pv_ilib :- pv_ilib.
pv_ilib_il1r1, nv_ilib_il1r1.
nv_ilib_il1r1 :- nv_il1r1, nv_ilib.
pv_ilib_il1r1 :- pv_il1r1.
pv_ilib_il1r1 :- pv_ilib.
pv_ilib_il1r1_myd88_irak1_irak4, nv_ilib_il1r1_myd88_irak1_irak4.
nv_ilib_il1r1_myd88_irak1_irak4 :- nv_ilib_il1r1, nv_irak1, nv_myd88, nv_irak4.
pv_ilib_il1r1_myd88_irak1_irak4 :- pv_ilib_il1r1.
pv_ilib_il1r1_myd88_irak1_irak4 :- pv_irak1.
pv_ilib_il1r1_myd88_irak1_irak4 :- pv_myd88.
pv_ilib_il1r1_myd88_irak1_irak4 :- pv_irak4.
pv_ilib_il1r1_myd88_irak1_irak4_traf6, nv_ilib_il1r1_myd88_irak1_irak4_traf6.
nv_ilib_il1r1_myd88_irak1_irak4_traf6 :- nv_ilib_il1r1_myd88_irak1_irak4, nv_traf6.
pv_ilib_il1r1_myd88_irak1_irak4_traf6 :- pv_ilib_il1r1_myd88_irak1_irak4.
pv_ilib_il1r1_myd88_irak1_irak4_traf6 :- pv_traf6.
pv_iparp, nv_iparp.
aux_0_44 :- nv_casp3nucleus.
aux_0_44 :- nv_casp7nucleus.
nv_iparp :- nv_parp, aux_0_44.
pv_iparp :- pv_parp.
pv_iparp :- pv_casp3nucleus, pv_casp7nucleus.
pv_irak1, nv_irak1.
nv_irak1 :- nv_external_activator.
pv_irak1 :- pv_external_activator.
pv_irak2, nv_irak2.
nv_irak2 :- nv_external_activator.
pv_irak2 :- pv_external_activator.
pv_irak4, nv_irak4.
nv_irak4 :- nv_external_activator.
pv_irak4 :- pv_external_activator.
pv_irf1_irf1_activator, nv_irf1_irf1_activator.
nv_irf1_irf1_activator :- nv_irf1_irf1_activator.
pv_irf1_irf1_activator :- pv_irf1_irf1_activator.
pv_irf1_irf1cytoplasm, nv_irf1_irf1cytoplasm.
nv_irf1_irf1cytoplasm :- nv_irf1cytoplasm.
pv_irf1_irf1cytoplasm :- pv_irf1cytoplasm.
pv_irf1_irf1nucleus, nv_irf1_irf1nucleus.
aux_0_45 :- nv_irf1_irf1cytoplasm.
aux_0_45 :- npp_v_irf1_irf1nucleus.
nv_irf1_irf1nucleus :- ppn_v_irf1_irf1nucleus, aux_0_45.
pv_irf1_irf1nucleus :- npn_v_irf1_irf1nucleus.
pv_irf1_irf1nucleus :- pv_irf1_irf1cytoplasm, ppp_v_irf1_irf1nucleus.
pv_irf1cytoplasm, nv_irf1cytoplasm.
nv_irf1cytoplasm :- nv_ckii.
nv_irf1cytoplasm :- nv_pka.
nv_irf1cytoplasm :- nv_pkc.
pv_irf1cytoplasm :- pv_ckii, pv_pka, pv_pkc.
pv_irf1gene, nv_irf1gene.
nv_irf1gene :- nv_stat1_stat1nucleus_p2.
pv_irf1gene :- pv_stat1_stat1nucleus_p2.
pv_irf2, nv_irf2.
nv_irf2 :- nv_irf2_activator.
pv_irf2 :- pv_irf2_activator.
pv_irf2_activator, nv_irf2_activator.
nv_irf2_activator :- nv_irf2_activator.
pv_irf2_activator :- pv_irf2_activator.
pv_irf2gene, nv_irf2gene.
aux_0_46 :- nv_irf1_irf1nucleus.
aux_0_46 :- npp_v_irf2gene.
nv_irf2gene :- ppn_v_irf2gene, aux_0_46.
pv_irf2gene :- npn_v_irf2gene.
pv_irf2gene :- pv_irf1_irf1nucleus, ppp_v_irf2gene.
pv_irf3, nv_irf3.
nv_irf3 :- nv_ikbke_tbk1.
nv_irf3 :- nv_tlr3_ticam1_ticam2_tbk1.
pv_irf3 :- pv_ikbke_tbk1, pv_tlr3_ticam1_ticam2_tbk1.
pv_irf3_irf3cytoplasm, nv_irf3_irf3cytoplasm.
nv_irf3_irf3cytoplasm :- nv_irf3.
pv_irf3_irf3cytoplasm :- pv_irf3.
pv_irf3_irf3nucleus, nv_irf3_irf3nucleus.
nv_irf3_irf3nucleus :- nv_irf3_irf3cytoplasm.
pv_irf3_irf3nucleus :- pv_irf3_irf3cytoplasm.
pv_irf3_irf5cytoplasm, nv_irf3_irf5cytoplasm.
nv_irf3_irf5cytoplasm :- nv_irf5.
pv_irf3_irf5cytoplasm :- pv_irf5.
pv_irf3_irf5nucleus, nv_irf3_irf5nucleus.
aux_0_47 :- nv_irf3_irf5cytoplasm.
aux_0_47 :- npp_v_irf3_irf5nucleus.
nv_irf3_irf5nucleus :- ppn_v_irf3_irf5nucleus, aux_0_47.
pv_irf3_irf5nucleus :- npn_v_irf3_irf5nucleus.
pv_irf3_irf5nucleus :- pv_irf3_irf5cytoplasm, ppp_v_irf3_irf5nucleus.
pv_irf3_irf7cytoplasm, nv_irf3_irf7cytoplasm.
nv_irf3_irf7cytoplasm :- nv_irf3, nv_irf7.
pv_irf3_irf7cytoplasm :- pv_irf3.
pv_irf3_irf7cytoplasm :- pv_irf7.
pv_irf3_irf7nucleus, nv_irf3_irf7nucleus.
nv_irf3_irf7nucleus :- nv_irf3_irf7cytoplasm.
pv_irf3_irf7nucleus :- pv_irf3_irf7cytoplasm.
pv_irf4, nv_irf4.
nv_irf4 :- nv_external_activator.
pv_irf4 :- pv_external_activator.
pv_irf5, nv_irf5.
nv_irf5 :- nv_tlr7_myd88_traf6_irf5.
nv_irf5 :- nv_virus.
nv_irf5 :- nv_tlr9_myd88_traf6_irf5.
pv_irf5 :- pv_tlr7_myd88_traf6_irf5, pv_virus, pv_tlr9_myd88_traf6_irf5.
pv_irf5_irf5cytoplasm, nv_irf5_irf5cytoplasm.
nv_irf5_irf5cytoplasm :- nv_irf5.
pv_irf5_irf5cytoplasm :- pv_irf5.
pv_irf5_irf5nucleus, nv_irf5_irf5nucleus.
nv_irf5_irf5nucleus :- nv_irf5_irf5cytoplasm.
pv_irf5_irf5nucleus :- pv_irf5_irf5cytoplasm.
pv_irf5_irf7cytoplasm, nv_irf5_irf7cytoplasm.
aux_0_48 :- nv_irf5.
aux_0_48 :- npp_v_irf5_irf7cytoplasm.
nv_irf5_irf7cytoplasm :- ppn_v_irf5_irf7cytoplasm, aux_0_48.
pv_irf5_irf7cytoplasm :- npn_v_irf5_irf7cytoplasm.
pv_irf5_irf7cytoplasm :- pv_irf5, ppp_v_irf5_irf7cytoplasm.
pv_irf5_irf7nucleus, nv_irf5_irf7nucleus.
aux_0_49 :- nv_irf5_irf7cytoplasm.
aux_0_49 :- npp_v_irf5_irf7nucleus.
nv_irf5_irf7nucleus :- ppn_v_irf5_irf7nucleus, aux_0_49.
pv_irf5_irf7nucleus :- npn_v_irf5_irf7nucleus.
pv_irf5_irf7nucleus :- pv_irf5_irf7cytoplasm, ppp_v_irf5_irf7nucleus.
pv_irf7, nv_irf7.
aux_0_50 :- nv_ikbke_tbk1.
aux_0_50 :- npp_v_irf7.
nv_irf7 :- ppn_v_irf7, aux_0_50.
pv_irf7 :- npn_v_irf7.
pv_irf7 :- pv_ikbke_tbk1, ppp_v_irf7.
pv_irf7_irf7cytoplasm, nv_irf7_irf7cytoplasm.
nv_irf7_irf7cytoplasm :- nv_irf7.
pv_irf7_irf7cytoplasm :- pv_irf7.
pv_irf7_irf7nucleus, nv_irf7_irf7nucleus.
nv_irf7_irf7nucleus :- nv_irf7_irf7cytoplasm.
pv_irf7_irf7nucleus :- pv_irf7_irf7cytoplasm.
pv_irf8, nv_irf8.
nv_irf8 :- nv_irf1_irf1nucleus.
nv_irf8 :- nv_irf2.
pv_irf8 :- pv_irf1_irf1nucleus, pv_irf2.
pv_irf9, nv_irf9.
nv_irf9 :- nv_external_activator.
pv_irf9 :- pv_external_activator.
pv_isgf3cytoplasm, nv_isgf3cytoplasm.
nv_isgf3cytoplasm :- nv_irf9, nv_stat1_stat2.
pv_isgf3cytoplasm :- pv_irf9.
pv_isgf3cytoplasm :- pv_stat1_stat2.
pv_isgf3nucleus, nv_isgf3nucleus.
nv_isgf3nucleus :- nv_isgf3cytoplasm.
pv_isgf3nucleus :- pv_isgf3cytoplasm.
pv_inactivation_of_protein_synthesis, nv_inactivation_of_protein_synthesis.
nv_inactivation_of_protein_synthesis :- nv_eif2s1.
pv_inactivation_of_protein_synthesis :- pv_eif2s1.
pv_inactive_dna_repair, nv_inactive_dna_repair.
nv_inactive_dna_repair :- nv_iparp.
pv_inactive_dna_repair :- pv_iparp.
pv_jak1, nv_jak1.
nv_jak1 :- nv_external_activator.
pv_jak1 :- pv_external_activator.
pv_jak2, nv_jak2.
nv_jak2 :- nv_external_activator.
pv_jak2 :- pv_external_activator.
pv_lmna, nv_lmna.
nv_lmna :- nv_external_activator.
pv_lmna :- pv_external_activator.
pv_lps, nv_lps.
nv_lps :- nv_bacteria.
pv_lps :- pv_bacteria.
pv_map3k14, nv_map3k14.
nv_map3k14 :- nv_cd40_cd40lg_traf3.
nv_map3k14 :- nv_tnf_tnfrsf1b_traf2.
nv_map3k14 :- nv_tnfsf13b_tnfrsf17_traf5.
pv_map3k14 :- pv_cd40_cd40lg_traf3, pv_tnf_tnfrsf1b_traf2, pv_tnfsf13b_tnfrsf17_traf5.
pv_map3k7, nv_map3k7.
nv_map3k7 :- nv_external_activator.
pv_map3k7 :- pv_external_activator.
pv_map3k7ip1, nv_map3k7ip1.
nv_map3k7ip1 :- nv_external_activator.
pv_map3k7ip1 :- pv_external_activator.
pv_map3k7ip1_map3k7ip2_map3k7, nv_map3k7ip1_map3k7ip2_map3k7.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_ilib_il1r1_myd88_irak1_irak4_traf6, nv_map3k7, nv_map3k7ip1, nv_map3k7ip2.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_map3k7, nv_map3k7ip1, nv_map3k7ip2, nv_tlr7_myd88_irak1_irak4_traf6.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_map3k7, nv_map3k7ip1, nv_map3k7ip2, nv_tlr3_ticam1_ticam2_traf6.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_map3k7, nv_map3k7ip1, nv_map3k7ip2, nv_tlr9_myd88_irak1_irak4_traf6.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_map3k7, nv_map3k7ip1, nv_map3k7ip2, nv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_map3k7, nv_map3k7ip1, nv_map3k7ip2, nv_tlr5_myd88_irak1_irak4_traf6.
nv_map3k7ip1_map3k7ip2_map3k7 :- nv_map3k7, nv_map3k7ip1, nv_map3k7ip2, nv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6.
aux_0_51 :- pv_ilib_il1r1_myd88_irak1_irak4_traf6.
aux_0_51 :- pv_map3k7.
aux_0_51 :- pv_map3k7ip1.
aux_0_51 :- pv_map3k7ip2.
aux_0_52 :- pv_map3k7.
aux_0_52 :- pv_map3k7ip1.
aux_0_52 :- pv_map3k7ip2.
aux_0_52 :- pv_tlr7_myd88_irak1_irak4_traf6.
aux_0_53 :- pv_map3k7.
aux_0_53 :- pv_map3k7ip1.
aux_0_53 :- pv_map3k7ip2.
aux_0_53 :- pv_tlr3_ticam1_ticam2_traf6.
aux_0_54 :- pv_map3k7.
aux_0_54 :- pv_map3k7ip1.
aux_0_54 :- pv_map3k7ip2.
aux_0_54 :- pv_tlr9_myd88_irak1_irak4_traf6.
aux_0_55 :- pv_map3k7.
aux_0_55 :- pv_map3k7ip1.
aux_0_55 :- pv_map3k7ip2.
aux_0_55 :- pv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6.
aux_0_56 :- pv_map3k7.
aux_0_56 :- pv_map3k7ip1.
aux_0_56 :- pv_map3k7ip2.
aux_0_56 :- pv_tlr5_myd88_irak1_irak4_traf6.
aux_0_57 :- pv_map3k7.
aux_0_57 :- pv_map3k7ip1.
aux_0_57 :- pv_map3k7ip2.
aux_0_57 :- pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6.
pv_map3k7ip1_map3k7ip2_map3k7 :- aux_0_51, aux_0_52, aux_0_53, aux_0_54, aux_0_55, aux_0_56, aux_0_57.
pv_map3k7ip2, nv_map3k7ip2.
nv_map3k7ip2 :- nv_external_activator.
pv_map3k7ip2 :- pv_external_activator.
pv_mdm2gene, nv_mdm2gene.
nv_mdm2gene :- nv_tp53nucleus.
pv_mdm2gene :- pv_tp53nucleus.
pv_myd88, nv_myd88.
nv_myd88 :- nv_external_activator.
pv_myd88 :- pv_external_activator.
pv_mitochondrial_activator, nv_mitochondrial_activator.
nv_mitochondrial_activator :- nv_mitochondrial_activator.
pv_mitochondrial_activator :- pv_mitochondrial_activator.
pv_nfkb1_p50, nv_nfkb1_p50.
nv_nfkb1_p50 :- nv_rela_nfkb1_activator.
pv_nfkb1_p50 :- pv_rela_nfkb1_activator.
pv_nfkb2p100, nv_nfkb2p100.
nv_nfkb2p100 :- nv_external_activator.
pv_nfkb2p100 :- pv_external_activator.
pv_nfkb2p100_nfkb2p100_ub, nv_nfkb2p100_nfkb2p100_ub.
aux_0_58 :- npp_v_nfkb2p100_nfkb2p100_ub.
aux_0_58 :- nv_nfkb2p100_nfkb2p100cytoplasm, nv_ub.
nv_nfkb2p100_nfkb2p100_ub :- ppn_v_nfkb2p100_nfkb2p100_ub, aux_0_58.
pv_nfkb2p100_nfkb2p100_ub :- npn_v_nfkb2p100_nfkb2p100_ub.
aux_0_59 :- pv_nfkb2p100_nfkb2p100cytoplasm.
aux_0_59 :- pv_ub.
pv_nfkb2p100_nfkb2p100_ub :- ppp_v_nfkb2p100_nfkb2p100_ub, aux_0_59.
pv_nfkb2p100_nfkb2p100cytoplasm, nv_nfkb2p100_nfkb2p100cytoplasm.
nv_nfkb2p100_nfkb2p100cytoplasm :- nv_ikbkg_chuk_ikbkb, nv_nfkb2p100.
pv_nfkb2p100_nfkb2p100cytoplasm :- pv_ikbkg_chuk_ikbkb.
pv_nfkb2p100_nfkb2p100cytoplasm :- pv_nfkb2p100.
pv_nfkb2p100_relb_ub, nv_nfkb2p100_relb_ub.
nv_nfkb2p100_relb_ub :- nv_ub, nv_nfkb2p100_relbcytoplasm.
pv_nfkb2p100_relb_ub :- pv_ub.
pv_nfkb2p100_relb_ub :- pv_nfkb2p100_relbcytoplasm.
pv_nfkb2p100_relbcytoplasm, nv_nfkb2p100_relbcytoplasm.
nv_nfkb2p100_relbcytoplasm :- nv_chuk_chuk, nv_nfkb2p100, nv_relb.
pv_nfkb2p100_relbcytoplasm :- pv_chuk_chuk.
pv_nfkb2p100_relbcytoplasm :- pv_nfkb2p100.
pv_nfkb2p100_relbcytoplasm :- pv_relb.
pv_nfkb2p52_nfkb2p52cytoplasm, nv_nfkb2p52_nfkb2p52cytoplasm.
nv_nfkb2p52_nfkb2p52cytoplasm :- nv_nfkb2p100_nfkb2p100_ub, nv_proteasome.
pv_nfkb2p52_nfkb2p52cytoplasm :- pv_nfkb2p100_nfkb2p100_ub.
pv_nfkb2p52_nfkb2p52cytoplasm :- pv_proteasome.
pv_nfkb2p52_nfkb2p52nucleus, nv_nfkb2p52_nfkb2p52nucleus.
aux_0_60 :- nv_nfkb2p52_nfkb2p52cytoplasm.
aux_0_60 :- npp_v_nfkb2p52_nfkb2p52nucleus.
nv_nfkb2p52_nfkb2p52nucleus :- ppn_v_nfkb2p52_nfkb2p52nucleus, aux_0_60.
pv_nfkb2p52_nfkb2p52nucleus :- npn_v_nfkb2p52_nfkb2p52nucleus.
pv_nfkb2p52_nfkb2p52nucleus :- pv_nfkb2p52_nfkb2p52cytoplasm, ppp_v_nfkb2p52_nfkb2p52nucleus.
pv_nfkb2p52_relbcytoplasm, nv_nfkb2p52_relbcytoplasm.
aux_0_61 :- npp_v_nfkb2p52_relbcytoplasm.
aux_0_61 :- nv_nfkb2p100_relb_ub, nv_proteasome.
nv_nfkb2p52_relbcytoplasm :- ppn_v_nfkb2p52_relbcytoplasm, aux_0_61.
pv_nfkb2p52_relbcytoplasm :- npn_v_nfkb2p52_relbcytoplasm.
aux_0_62 :- pv_nfkb2p100_relb_ub.
aux_0_62 :- pv_proteasome.
pv_nfkb2p52_relbcytoplasm :- ppp_v_nfkb2p52_relbcytoplasm, aux_0_62.
pv_nfkb2p52_relbnucleus, nv_nfkb2p52_relbnucleus.
nv_nfkb2p52_relbnucleus :- nv_nfkb2p52_relbcytoplasm.
pv_nfkb2p52_relbnucleus :- pv_nfkb2p52_relbcytoplasm.
pv_nfkbia, nv_nfkbia.
nv_nfkbia :- nv_rela_nfkb1_activator.
nv_nfkbia :- nv_nfkbia_relap65_nfkb1p50.
pv_nfkbia :- pv_rela_nfkb1_activator, pv_nfkbia_relap65_nfkb1p50.
pv_nfkbia_relap65_nfkb1p50, nv_nfkbia_relap65_nfkb1p50.
aux_0_63 :- npp_v_nfkbia_relap65_nfkb1p50.
aux_0_63 :- nv_nfkb1_p50, nv_nfkbia, nv_tnf_ikbkg_complex, nv_rela_p65.
aux_0_63 :- nv_ikbkg_chuk_ikbkb, nv_nfkb1_p50, nv_nfkbia, nv_rela_p65.
nv_nfkbia_relap65_nfkb1p50 :- ppn_v_nfkbia_relap65_nfkb1p50, aux_0_63.
pv_nfkbia_relap65_nfkb1p50 :- npn_v_nfkbia_relap65_nfkb1p50.
aux_0_64 :- pv_nfkb1_p50.
aux_0_64 :- pv_nfkbia.
aux_0_64 :- pv_tnf_ikbkg_complex.
aux_0_64 :- pv_rela_p65.
aux_0_65 :- pv_ikbkg_chuk_ikbkb.
aux_0_65 :- pv_nfkb1_p50.
aux_0_65 :- pv_nfkbia.
aux_0_65 :- pv_rela_p65.
pv_nfkbia_relap65_nfkb1p50 :- ppp_v_nfkbia_relap65_nfkb1p50, aux_0_64, aux_0_65.
pv_nos2agene, nv_nos2agene.
nv_nos2agene :- nv_external_activator.
pv_nos2agene :- pv_external_activator.
pv_oas1gene, nv_oas1gene.
nv_oas1gene :- nv_irf5_irf5nucleus.
nv_oas1gene :- nv_irf1_irf1nucleus.
nv_oas1gene :- nv_isgf3nucleus.
nv_oas1gene :- nv_irf8.
pv_oas1gene :- pv_irf5_irf5nucleus, pv_irf1_irf1nucleus, pv_isgf3nucleus, pv_irf8.
pv_parp, nv_parp.
nv_parp :- nv_external_activator.
pv_parp :- pv_external_activator.
pv_pdcd8_hspa1a, nv_pdcd8_hspa1a.
nv_pdcd8_hspa1a :- nv_hspa1a, nv_pdcd8cytoplasm.
pv_pdcd8_hspa1a :- pv_hspa1a.
pv_pdcd8_hspa1a :- pv_pdcd8cytoplasm.
pv_pdcd8cytoplasm, nv_pdcd8cytoplasm.
nv_pdcd8cytoplasm :- nv_tbid, nv_pdcd8mitochondria.
pv_pdcd8cytoplasm :- pv_tbid.
pv_pdcd8cytoplasm :- pv_pdcd8mitochondria.
pv_pdcd8mitochondria, nv_pdcd8mitochondria.
nv_pdcd8mitochondria :- nv_mitochondrial_activator.
pv_pdcd8mitochondria :- pv_mitochondrial_activator.
pv_pdcd8nucleus, nv_pdcd8nucleus.
nv_pdcd8nucleus :- nv_pdcd8cytoplasm.
pv_pdcd8nucleus :- pv_pdcd8cytoplasm.
pv_pka, nv_pka.
aux_0_66 :- nv_irf1_irf1_activator.
aux_0_66 :- npp_v_pka.
nv_pka :- ppn_v_pka, aux_0_66.
pv_pka :- npn_v_pka.
pv_pka :- pv_irf1_irf1_activator, ppp_v_pka.
pv_pkc, nv_pkc.
nv_pkc :- nv_irf1_irf1_activator.
pv_pkc :- pv_irf1_irf1_activator.
pv_plscr1gene, nv_plscr1gene.
nv_plscr1gene :- nv_irf5_irf5nucleus.
pv_plscr1gene :- pv_irf5_irf5nucleus.
pv_pmaipgene, nv_pmaipgene.
nv_pmaipgene :- nv_irf5_irf5nucleus.
pv_pmaipgene :- pv_irf5_irf5nucleus.
pv_prkcd, nv_prkcd.
nv_prkcd :- nv_external_activator.
pv_prkcd :- pv_external_activator.
pv_prkcz, nv_prkcz.
nv_prkcz :- nv_external_activator.
pv_prkcz :- pv_external_activator.
pv_prkra, nv_prkra.
nv_prkra :- nv_external_activator.
pv_prkra :- pv_external_activator.
pv_prkragene, nv_prkragene.
nv_prkragene :- nv_irf5_irf5nucleus.
pv_prkragene :- pv_irf5_irf5nucleus.
pv_psmb9gene, nv_psmb9gene.
nv_psmb9gene :- nv_irf1_irf1nucleus.
nv_psmb9gene :- nv_irf2.
pv_psmb9gene :- pv_irf1_irf1nucleus, pv_irf2.
pv_ptp, nv_ptp.
aux_0_67 :- nv_external_activator.
aux_0_67 :- npp_v_ptp.
nv_ptp :- ppn_v_ptp, aux_0_67.
pv_ptp :- npn_v_ptp.
pv_ptp :- pv_external_activator, ppp_v_ptp.
pv_ptpn2, nv_ptpn2.
nv_ptpn2 :- nv_external_activator.
pv_ptpn2 :- pv_external_activator.
pv_procasp1, nv_procasp1.
nv_procasp1 :- nv_external_activator.
pv_procasp1 :- pv_external_activator.
pv_procasp10, nv_procasp10.
nv_procasp10 :- nv_external_activator.
pv_procasp10 :- pv_external_activator.
pv_procasp2, nv_procasp2.
nv_procasp2 :- nv_external_activator.
pv_procasp2 :- pv_external_activator.
pv_procasp3, nv_procasp3.
nv_procasp3 :- nv_casp3_activator.
pv_procasp3 :- pv_casp3_activator.
pv_procasp4, nv_procasp4.
nv_procasp4 :- nv_external_activator.
pv_procasp4 :- pv_external_activator.
pv_procasp6, nv_procasp6.
nv_procasp6 :- nv_casp6_activator.
pv_procasp6 :- pv_casp6_activator.
pv_procasp7, nv_procasp7.
nv_procasp7 :- nv_casp7_activator.
pv_procasp7 :- pv_casp7_activator.
pv_procasp8, nv_procasp8.
nv_procasp8 :- nv_external_activator.
pv_procasp8 :- pv_external_activator.
pv_proteasome, nv_proteasome.
nv_proteasome :- nv_external_activator.
pv_proteasome :- pv_external_activator.
pv_rela_nfkb1_activator, nv_rela_nfkb1_activator.
nv_rela_nfkb1_activator :- nv_rela_nfkb1_activator.
pv_rela_nfkb1_activator :- pv_rela_nfkb1_activator.
pv_rela_p65, nv_rela_p65.
nv_rela_p65 :- nv_rela_nfkb1_activator.
pv_rela_p65 :- pv_rela_nfkb1_activator.
pv_relap65_nfbk1p50nucleus, nv_relap65_nfbk1p50nucleus.
nv_relap65_nfbk1p50nucleus :- nv_relap65_nfkb1p50cytoplasm.
pv_relap65_nfbk1p50nucleus :- pv_relap65_nfkb1p50cytoplasm.
pv_relap65_nfkb1p50cytoplasm, nv_relap65_nfkb1p50cytoplasm.
aux_0_68 :- nv_chuk.
aux_0_68 :- nv_ikbkb.
aux_0_68 :- nv_tbk1.
aux_0_68 :- nv_map3k7.
aux_0_68 :- nv_prkcz.
aux_0_68 :- nv_rps6ka5.
nv_relap65_nfkb1p50cytoplasm :- nv_nfkbia_relap65_nfkb1p50, aux_0_68.
pv_relap65_nfkb1p50cytoplasm :- pv_nfkbia_relap65_nfkb1p50.
pv_relap65_nfkb1p50cytoplasm :- pv_chuk, pv_ikbkb, pv_tbk1, pv_map3k7, pv_prkcz, pv_rps6ka5.
pv_relb, nv_relb.
nv_relb :- nv_external_activator.
pv_relb :- pv_external_activator.
pv_ripk1, nv_ripk1.
nv_ripk1 :- nv_external_activator.
pv_ripk1 :- pv_external_activator.
pv_ripk1gene, nv_ripk1gene.
nv_ripk1gene :- nv_irf5_irf5nucleus.
pv_ripk1gene :- pv_irf5_irf5nucleus.
pv_ripk3, nv_ripk3.
aux_0_69 :- nv_external_activator.
aux_0_69 :- npp_v_ripk3.
nv_ripk3 :- ppn_v_ripk3, aux_0_69.
pv_ripk3 :- npn_v_ripk3.
pv_ripk3 :- pv_external_activator, ppp_v_ripk3.
pv_rps6ka5, nv_rps6ka5.
nv_rps6ka5 :- nv_external_activator.
pv_rps6ka5 :- pv_external_activator.
pv_socs1, nv_socs1.
nv_socs1 :- nv_external_activator.
pv_socs1 :- pv_external_activator.
pv_socs3, nv_socs3.
nv_socs3 :- nv_external_activator.
pv_socs3 :- pv_external_activator.
pv_sod2gene, nv_sod2gene.
nv_sod2gene :- nv_relap65_nfbk1p50nucleus.
pv_sod2gene :- pv_relap65_nfbk1p50nucleus.
pv_sp100gene, nv_sp100gene.
nv_sp100gene :- nv_irf5_irf5nucleus.
pv_sp100gene :- pv_irf5_irf5nucleus.
pv_spi1, nv_spi1.
aux_0_70 :- nv_external_activator.
aux_0_70 :- npp_v_spi1.
nv_spi1 :- ppn_v_spi1, aux_0_70.
pv_spi1 :- npn_v_spi1.
pv_spi1 :- pv_external_activator, ppp_v_spi1.
pv_stat1, nv_stat1.
aux_0_71 :- nv_ifngr.
aux_0_71 :- npp_v_stat1.
nv_stat1 :- ppn_v_stat1, aux_0_71.
pv_stat1 :- npn_v_stat1.
pv_stat1 :- pv_ifngr, ppp_v_stat1.
pv_stat1_stat1_irf9cytoplasm, nv_stat1_stat1_irf9cytoplasm.
nv_stat1_stat1_irf9cytoplasm :- nv_irf9, nv_stat1.
pv_stat1_stat1_irf9cytoplasm :- pv_irf9.
pv_stat1_stat1_irf9cytoplasm :- pv_stat1.
pv_stat1_stat1_irf9nucleus, nv_stat1_stat1_irf9nucleus.
nv_stat1_stat1_irf9nucleus :- nv_stat1_stat1_irf9cytoplasm.
pv_stat1_stat1_irf9nucleus :- pv_stat1_stat1_irf9cytoplasm.
pv_stat1_stat1cytoplasm, nv_stat1_stat1cytoplasm.
aux_0_72 :- npp_v_stat1_stat1cytoplasm.
aux_0_72 :- nv_prkcd, nv_stat1.
nv_stat1_stat1cytoplasm :- ppn_v_stat1_stat1cytoplasm, aux_0_72.
pv_stat1_stat1cytoplasm :- npn_v_stat1_stat1cytoplasm.
aux_0_73 :- pv_prkcd.
aux_0_73 :- pv_stat1.
pv_stat1_stat1cytoplasm :- ppp_v_stat1_stat1cytoplasm, aux_0_73.
pv_stat1_stat1nucleus_p1, nv_stat1_stat1nucleus_p1.
nv_stat1_stat1nucleus_p1 :- nv_stat1_stat1cytoplasm.
pv_stat1_stat1nucleus_p1 :- pv_stat1_stat1cytoplasm.
pv_stat1_stat1nucleus_p2, nv_stat1_stat1nucleus_p2.
nv_stat1_stat1nucleus_p2 :- nv_stat1_stat1nucleus_p1.
pv_stat1_stat1nucleus_p2 :- pv_stat1_stat1nucleus_p1.
pv_stat1_stat2, nv_stat1_stat2.
nv_stat1_stat2 :- nv_stat1, nv_stat2.
pv_stat1_stat2 :- pv_stat1.
pv_stat1_stat2 :- pv_stat2.
pv_stat1gene, nv_stat1gene.
nv_stat1gene :- nv_irf1_irf1nucleus.
pv_stat1gene :- pv_irf1_irf1nucleus.
pv_stat2, nv_stat2.
aux_0_74 :- nv_ifnar.
aux_0_74 :- npp_v_stat2.
nv_stat2 :- ppn_v_stat2, aux_0_74.
pv_stat2 :- npn_v_stat2.
pv_stat2 :- pv_ifnar, ppp_v_stat2.
pv_tap1gene, nv_tap1gene.
nv_tap1gene :- nv_irf1_irf1nucleus.
nv_tap1gene :- nv_irf2.
pv_tap1gene :- pv_irf1_irf1nucleus, pv_irf2.
pv_tbk1, nv_tbk1.
aux_0_75 :- nv_external_activator.
aux_0_75 :- npp_v_tbk1.
nv_tbk1 :- ppn_v_tbk1, aux_0_75.
pv_tbk1 :- npn_v_tbk1.
pv_tbk1 :- pv_external_activator, ppp_v_tbk1.
pv_ticam1, nv_ticam1.
nv_ticam1 :- nv_external_activator.
pv_ticam1 :- pv_external_activator.
pv_ticam2, nv_ticam2.
nv_ticam2 :- nv_external_activator.
pv_ticam2 :- pv_external_activator.
pv_tirap, nv_tirap.
nv_tirap :- nv_external_activator.
pv_tirap :- pv_external_activator.
pv_tlr1_tlr2, nv_tlr1_tlr2.
nv_tlr1_tlr2 :- nv_triacyl_lipopeptides.
pv_tlr1_tlr2 :- pv_triacyl_lipopeptides.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4, nv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4.
nv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- nv_irak1, nv_myd88, nv_irak4, nv_irak2, nv_tirap, nv_tlr1_tlr2.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- pv_irak1.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- pv_myd88.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- pv_irak4.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- pv_irak2.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- pv_tirap.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4 :- pv_tlr1_tlr2.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6, nv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6.
nv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6 :- nv_traf6, nv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6 :- pv_traf6.
pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4_traf6 :- pv_tlr1_tlr2_tirap_myd88_irak2_irak1_irak4.
pv_tlr2, nv_tlr2.
nv_tlr2 :- nv_external_activator.
pv_tlr2 :- pv_external_activator.
pv_tlr2_tlr6, nv_tlr2_tlr6.
nv_tlr2_tlr6 :- nv_diacyl_lipopeptides, nv_tlr2, nv_tlr6.
pv_tlr2_tlr6 :- pv_diacyl_lipopeptides.
pv_tlr2_tlr6 :- pv_tlr2.
pv_tlr2_tlr6 :- pv_tlr6.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4, nv_tlr2_tlr6_tollip_myd88_irak1_irak4.
nv_tlr2_tlr6_tollip_myd88_irak1_irak4 :- nv_irak1, nv_myd88, nv_irak4, nv_tlr2_tlr6, nv_tollip.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4 :- pv_irak1.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4 :- pv_myd88.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4 :- pv_irak4.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4 :- pv_tlr2_tlr6.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4 :- pv_tollip.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6, nv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6.
nv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6 :- nv_traf6, nv_tlr2_tlr6_tollip_myd88_irak1_irak4.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6 :- pv_traf6.
pv_tlr2_tlr6_tollip_myd88_irak1_irak4_traf6 :- pv_tlr2_tlr6_tollip_myd88_irak1_irak4.
pv_tlr3, nv_tlr3.
nv_tlr3 :- nv_external_activator.
pv_tlr3 :- pv_external_activator.
pv_tlr3_ticam1_ticam2, nv_tlr3_ticam1_ticam2.
nv_tlr3_ticam1_ticam2 :- nv_ticam1, nv_ticam2, nv_tlr3_tlr3.
pv_tlr3_ticam1_ticam2 :- pv_ticam1.
pv_tlr3_ticam1_ticam2 :- pv_ticam2.
pv_tlr3_ticam1_ticam2 :- pv_tlr3_tlr3.
pv_tlr3_ticam1_ticam2_ripk1, nv_tlr3_ticam1_ticam2_ripk1.
nv_tlr3_ticam1_ticam2_ripk1 :- nv_ripk1, nv_tlr3_ticam1_ticam2.
pv_tlr3_ticam1_ticam2_ripk1 :- pv_ripk1.
pv_tlr3_ticam1_ticam2_ripk1 :- pv_tlr3_ticam1_ticam2.
pv_tlr3_ticam1_ticam2_ripk1_ripk3, nv_tlr3_ticam1_ticam2_ripk1_ripk3.
nv_tlr3_ticam1_ticam2_ripk1_ripk3 :- nv_ripk3, nv_tlr3_ticam1_ticam2_ripk1.
pv_tlr3_ticam1_ticam2_ripk1_ripk3 :- pv_ripk3.
pv_tlr3_ticam1_ticam2_ripk1_ripk3 :- pv_tlr3_ticam1_ticam2_ripk1.
pv_tlr3_ticam1_ticam2_tbk1, nv_tlr3_ticam1_ticam2_tbk1.
nv_tlr3_ticam1_ticam2_tbk1 :- nv_tbk1, nv_tlr3_ticam1_ticam2.
pv_tlr3_ticam1_ticam2_tbk1 :- pv_tbk1.
pv_tlr3_ticam1_ticam2_tbk1 :- pv_tlr3_ticam1_ticam2.
pv_tlr3_ticam1_ticam2_traf6, nv_tlr3_ticam1_ticam2_traf6.
nv_tlr3_ticam1_ticam2_traf6 :- nv_traf6, nv_tlr3_ticam1_ticam2.
pv_tlr3_ticam1_ticam2_traf6 :- pv_traf6.
pv_tlr3_ticam1_ticam2_traf6 :- pv_tlr3_ticam1_ticam2.
pv_tlr3_tlr3, nv_tlr3_tlr3.
nv_tlr3_tlr3 :- nv_dsrna, nv_tlr3.
pv_tlr3_tlr3 :- pv_dsrna.
pv_tlr3_tlr3 :- pv_tlr3.
pv_tlr4, nv_tlr4.
nv_tlr4 :- nv_lps.
pv_tlr4 :- pv_lps.
pv_tlr4_ticam1_ticam2, nv_tlr4_ticam1_ticam2.
nv_tlr4_ticam1_ticam2 :- nv_ticam1, nv_ticam2, nv_tlr4.
pv_tlr4_ticam1_ticam2 :- pv_ticam1.
pv_tlr4_ticam1_ticam2 :- pv_ticam2.
pv_tlr4_ticam1_ticam2 :- pv_tlr4.
pv_tlr5, nv_tlr5.
nv_tlr5 :- nv_external_activator.
pv_tlr5 :- pv_external_activator.
pv_tlr5_myd88_irak1_irak4, nv_tlr5_myd88_irak1_irak4.
nv_tlr5_myd88_irak1_irak4 :- nv_irak1, nv_myd88, nv_irak4, nv_tlr5_tlr5.
pv_tlr5_myd88_irak1_irak4 :- pv_irak1.
pv_tlr5_myd88_irak1_irak4 :- pv_myd88.
pv_tlr5_myd88_irak1_irak4 :- pv_irak4.
pv_tlr5_myd88_irak1_irak4 :- pv_tlr5_tlr5.
pv_tlr5_myd88_irak1_irak4_traf6, nv_tlr5_myd88_irak1_irak4_traf6.
nv_tlr5_myd88_irak1_irak4_traf6 :- nv_traf6, nv_tlr5_myd88_irak1_irak4.
pv_tlr5_myd88_irak1_irak4_traf6 :- pv_traf6.
pv_tlr5_myd88_irak1_irak4_traf6 :- pv_tlr5_myd88_irak1_irak4.
pv_tlr5_tlr5, nv_tlr5_tlr5.
nv_tlr5_tlr5 :- nv_flagellin, nv_tlr5.
pv_tlr5_tlr5 :- pv_flagellin.
pv_tlr5_tlr5 :- pv_tlr5.
pv_tlr6, nv_tlr6.
nv_tlr6 :- nv_external_activator.
pv_tlr6 :- pv_external_activator.
pv_tlr7, nv_tlr7.
nv_tlr7 :- nv_external_activator.
pv_tlr7 :- pv_external_activator.
pv_tlr7_myd88_irak1_irak4, nv_tlr7_myd88_irak1_irak4.
nv_tlr7_myd88_irak1_irak4 :- nv_irak1, nv_myd88, nv_irak4, nv_tlr7_tlr7.
pv_tlr7_myd88_irak1_irak4 :- pv_irak1.
pv_tlr7_myd88_irak1_irak4 :- pv_myd88.
pv_tlr7_myd88_irak1_irak4 :- pv_irak4.
pv_tlr7_myd88_irak1_irak4 :- pv_tlr7_tlr7.
pv_tlr7_myd88_irak1_irak4_traf6, nv_tlr7_myd88_irak1_irak4_traf6.
nv_tlr7_myd88_irak1_irak4_traf6 :- nv_traf6, nv_tlr7_myd88_irak1_irak4.
pv_tlr7_myd88_irak1_irak4_traf6 :- pv_traf6.
pv_tlr7_myd88_irak1_irak4_traf6 :- pv_tlr7_myd88_irak1_irak4.
pv_tlr7_myd88_traf6_irf5, nv_tlr7_myd88_traf6_irf5.
aux_0_76 :- npp_v_tlr7_myd88_traf6_irf5.
aux_0_76 :- nv_myd88, nv_traf6, pv_irf5, nv_tlr7_tlr7.
nv_tlr7_myd88_traf6_irf5 :- ppn_v_tlr7_myd88_traf6_irf5, aux_0_76.
pv_tlr7_myd88_traf6_irf5 :- npn_v_tlr7_myd88_traf6_irf5.
aux_0_77 :- pv_myd88.
aux_0_77 :- pv_traf6.
aux_0_77 :- nv_irf5.
aux_0_77 :- pv_tlr7_tlr7.
pv_tlr7_myd88_traf6_irf5 :- ppp_v_tlr7_myd88_traf6_irf5, aux_0_77.
pv_tlr7_tlr7, nv_tlr7_tlr7.
aux_0_78 :- npp_v_tlr7_tlr7.
aux_0_78 :- nv_tlr7, nv_ssrna.
nv_tlr7_tlr7 :- ppn_v_tlr7_tlr7, aux_0_78.
pv_tlr7_tlr7 :- npn_v_tlr7_tlr7.
aux_0_79 :- pv_tlr7.
aux_0_79 :- pv_ssrna.
pv_tlr7_tlr7 :- ppp_v_tlr7_tlr7, aux_0_79.
pv_tlr9, nv_tlr9.
nv_tlr9 :- nv_external_activator.
pv_tlr9 :- pv_external_activator.
pv_tlr9_myd88_irak1_irak4, nv_tlr9_myd88_irak1_irak4.
nv_tlr9_myd88_irak1_irak4 :- nv_irak1, nv_myd88, nv_irak4, nv_tlr9_tlr9.
pv_tlr9_myd88_irak1_irak4 :- pv_irak1.
pv_tlr9_myd88_irak1_irak4 :- pv_myd88.
pv_tlr9_myd88_irak1_irak4 :- pv_irak4.
pv_tlr9_myd88_irak1_irak4 :- pv_tlr9_tlr9.
pv_tlr9_myd88_irak1_irak4_traf6, nv_tlr9_myd88_irak1_irak4_traf6.
nv_tlr9_myd88_irak1_irak4_traf6 :- nv_traf6, nv_tlr9_myd88_irak1_irak4.
pv_tlr9_myd88_irak1_irak4_traf6 :- pv_traf6.
pv_tlr9_myd88_irak1_irak4_traf6 :- pv_tlr9_myd88_irak1_irak4.
pv_tlr9_myd88_traf6, nv_tlr9_myd88_traf6.
nv_tlr9_myd88_traf6 :- nv_tlr9_myd88_irak1_irak4_traf6.
pv_tlr9_myd88_traf6 :- pv_tlr9_myd88_irak1_irak4_traf6.
pv_tlr9_myd88_traf6_irf5, nv_tlr9_myd88_traf6_irf5.
nv_tlr9_myd88_traf6_irf5 :- nv_myd88, nv_traf6, pv_irf5, nv_tlr9_tlr9.
pv_tlr9_myd88_traf6_irf5 :- pv_myd88.
pv_tlr9_myd88_traf6_irf5 :- pv_traf6.
pv_tlr9_myd88_traf6_irf5 :- nv_irf5.
pv_tlr9_myd88_traf6_irf5 :- pv_tlr9_tlr9.
pv_tlr9_tlr9, nv_tlr9_tlr9.
aux_0_80 :- npp_v_tlr9_tlr9.
aux_0_80 :- nv_tlr9, nv_viral_bacterial_cpg.
nv_tlr9_tlr9 :- ppn_v_tlr9_tlr9, aux_0_80.
pv_tlr9_tlr9 :- npn_v_tlr9_tlr9.
aux_0_81 :- pv_tlr9.
aux_0_81 :- pv_viral_bacterial_cpg.
pv_tlr9_tlr9 :- ppp_v_tlr9_tlr9, aux_0_81.
pv_tnf, nv_tnf.
nv_tnf :- nv_tnf.
pv_tnf :- pv_tnf.
pv_tnfrsf10a, nv_tnfrsf10a.
nv_tnfrsf10a :- nv_external_activator.
pv_tnfrsf10a :- pv_external_activator.
pv_tnfrsf10b, nv_tnfrsf10b.
nv_tnfrsf10b :- nv_external_activator.
pv_tnfrsf10b :- pv_external_activator.
pv_tnfrsf10bgene, nv_tnfrsf10bgene.
nv_tnfrsf10bgene :- nv_tp53nucleus.
pv_tnfrsf10bgene :- pv_tp53nucleus.
pv_tnfrsf17, nv_tnfrsf17.
nv_tnfrsf17 :- nv_external_activator.
pv_tnfrsf17 :- pv_external_activator.
pv_tnfrsf1a, nv_tnfrsf1a.
nv_tnfrsf1a :- nv_external_activator.
pv_tnfrsf1a :- pv_external_activator.
pv_tnfrsf1b, nv_tnfrsf1b.
aux_0_82 :- nv_external_activator.
aux_0_82 :- npp_v_tnfrsf1b.
nv_tnfrsf1b :- ppn_v_tnfrsf1b, aux_0_82.
pv_tnfrsf1b :- npn_v_tnfrsf1b.
pv_tnfrsf1b :- pv_external_activator, ppp_v_tnfrsf1b.
pv_tnfsf10, nv_tnfsf10.
nv_tnfsf10 :- nv_tnfsf10.
pv_tnfsf10 :- pv_tnfsf10.
pv_tnfsf10_tnfrsf10a, nv_tnfsf10_tnfrsf10a.
nv_tnfsf10_tnfrsf10a :- nv_tnfrsf10a, nv_tnfsf10.
pv_tnfsf10_tnfrsf10a :- pv_tnfrsf10a.
pv_tnfsf10_tnfrsf10a :- pv_tnfsf10.
pv_tnfsf10_tnfrsf10a_fadd, nv_tnfsf10_tnfrsf10a_fadd.
nv_tnfsf10_tnfrsf10a_fadd :- nv_fadd, nv_tnfsf10_tnfrsf10a.
pv_tnfsf10_tnfrsf10a_fadd :- pv_fadd.
pv_tnfsf10_tnfrsf10a_fadd :- pv_tnfsf10_tnfrsf10a.
pv_tnfsf10_tnfsf10b, nv_tnfsf10_tnfsf10b.
nv_tnfsf10_tnfsf10b :- nv_tnfrsf10b, nv_tnfsf10.
pv_tnfsf10_tnfsf10b :- pv_tnfrsf10b.
pv_tnfsf10_tnfsf10b :- pv_tnfsf10.
pv_tnfsf10_tnfsf10b_fadd, nv_tnfsf10_tnfsf10b_fadd.
nv_tnfsf10_tnfsf10b_fadd :- nv_fadd, nv_tnfsf10_tnfsf10b.
pv_tnfsf10_tnfsf10b_fadd :- pv_fadd.
pv_tnfsf10_tnfsf10b_fadd :- pv_tnfsf10_tnfsf10b.
pv_tnfsf10gene, nv_tnfsf10gene.
nv_tnfsf10gene :- nv_irf5_irf5nucleus.
nv_tnfsf10gene :- nv_irf1_irf1nucleus.
pv_tnfsf10gene :- pv_irf5_irf5nucleus, pv_irf1_irf1nucleus.
pv_tnfsf13b, nv_tnfsf13b.
nv_tnfsf13b :- nv_tnfsf13b.
pv_tnfsf13b :- pv_tnfsf13b.
pv_tnfsf13b_tnfrsf17, nv_tnfsf13b_tnfrsf17.
nv_tnfsf13b_tnfrsf17 :- nv_tnfrsf17, nv_tnfsf13b.
pv_tnfsf13b_tnfrsf17 :- pv_tnfrsf17.
pv_tnfsf13b_tnfrsf17 :- pv_tnfsf13b.
pv_tnfsf13b_tnfrsf17_traf5, nv_tnfsf13b_tnfrsf17_traf5.
nv_tnfsf13b_tnfrsf17_traf5 :- nv_tnfsf13b_tnfrsf17, nv_traf5.
pv_tnfsf13b_tnfrsf17_traf5 :- pv_tnfsf13b_tnfrsf17.
pv_tnfsf13b_tnfrsf17_traf5 :- pv_traf5.
pv_tnf_bag4_tnfrsf1a, nv_tnf_bag4_tnfrsf1a.
aux_0_83 :- npp_v_tnf_bag4_tnfrsf1a.
aux_0_83 :- nv_bag4_tnfrsf1a, nv_tnf.
nv_tnf_bag4_tnfrsf1a :- ppn_v_tnf_bag4_tnfrsf1a, aux_0_83.
pv_tnf_bag4_tnfrsf1a :- npn_v_tnf_bag4_tnfrsf1a.
aux_0_84 :- pv_bag4_tnfrsf1a.
aux_0_84 :- pv_tnf.
pv_tnf_bag4_tnfrsf1a :- ppp_v_tnf_bag4_tnfrsf1a, aux_0_84.
pv_tnf_ikbkg_complex, nv_tnf_ikbkg_complex.
nv_tnf_ikbkg_complex :- nv_chuk, nv_ikbkb, nv_ikbkg, nv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1.
pv_tnf_ikbkg_complex :- pv_chuk.
pv_tnf_ikbkg_complex :- pv_ikbkb.
pv_tnf_ikbkg_complex :- pv_ikbkg.
pv_tnf_ikbkg_complex :- pv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1.
pv_tnf_tnfrsf1a, nv_tnf_tnfrsf1a.
nv_tnf_tnfrsf1a :- nv_tnf_bag4_tnfrsf1a.
pv_tnf_tnfrsf1a :- pv_tnf_bag4_tnfrsf1a.
pv_tnf_tnfrsf1a_fadd_tradd, nv_tnf_tnfrsf1a_fadd_tradd.
nv_tnf_tnfrsf1a_fadd_tradd :- nv_fadd, nv_tnf_tnfrsf1a, nv_tradd.
pv_tnf_tnfrsf1a_fadd_tradd :- pv_fadd.
pv_tnf_tnfrsf1a_fadd_tradd :- pv_tnf_tnfrsf1a.
pv_tnf_tnfrsf1a_fadd_tradd :- pv_tradd.
pv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1, nv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1.
nv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1 :- nv_tnf_tnfrsf1a_fadd_tradd, nv_ripk1, nv_traf2cytoplasm.
pv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1 :- pv_tnf_tnfrsf1a_fadd_tradd.
pv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1 :- pv_ripk1.
pv_tnf_tnfrsf1a_fadd_tradd_traf2_ripk1 :- pv_traf2cytoplasm.
pv_tnf_tnfrsf1b, nv_tnf_tnfrsf1b.
aux_0_85 :- npp_v_tnf_tnfrsf1b.
aux_0_85 :- nv_tnf, nv_tnfrsf1b.
nv_tnf_tnfrsf1b :- ppn_v_tnf_tnfrsf1b, aux_0_85.
pv_tnf_tnfrsf1b :- npn_v_tnf_tnfrsf1b.
aux_0_86 :- pv_tnf.
aux_0_86 :- pv_tnfrsf1b.
pv_tnf_tnfrsf1b :- ppp_v_tnf_tnfrsf1b, aux_0_86.
pv_tnf_tnfrsf1b_traf2, nv_tnf_tnfrsf1b_traf2.
nv_tnf_tnfrsf1b_traf2 :- nv_traf2cytoplasm, nv_tnf_tnfrsf1b.
pv_tnf_tnfrsf1b_traf2 :- pv_traf2cytoplasm.
pv_tnf_tnfrsf1b_traf2 :- pv_tnf_tnfrsf1b.
pv_tollip, nv_tollip.
nv_tollip :- nv_external_activator.
pv_tollip :- pv_external_activator.
pv_tp53cytoplasm, nv_tp53cytoplasm.
nv_tp53cytoplasm :- nv_eif2ak2_prkra.
pv_tp53cytoplasm :- pv_eif2ak2_prkra.
pv_tp53nucleus, nv_tp53nucleus.
nv_tp53nucleus :- nv_tp53cytoplasm.
pv_tp53nucleus :- pv_tp53cytoplasm.
pv_tradd, nv_tradd.
aux_0_87 :- nv_external_activator.
aux_0_87 :- npp_v_tradd.
nv_tradd :- ppn_v_tradd, aux_0_87.
pv_tradd :- npn_v_tradd.
pv_tradd :- pv_external_activator, ppp_v_tradd.
pv_traf1gene, nv_traf1gene.
nv_traf1gene :- nv_relap65_nfbk1p50nucleus.
pv_traf1gene :- pv_relap65_nfbk1p50nucleus.
pv_traf2cytoplasm, nv_traf2cytoplasm.
nv_traf2cytoplasm :- nv_external_activator.
pv_traf2cytoplasm :- pv_external_activator.
pv_traf2gene, nv_traf2gene.
aux_0_88 :- nv_relap65_nfbk1p50nucleus.
aux_0_88 :- npp_v_traf2gene.
nv_traf2gene :- ppn_v_traf2gene, aux_0_88.
pv_traf2gene :- npn_v_traf2gene.
pv_traf2gene :- pv_relap65_nfbk1p50nucleus, ppp_v_traf2gene.
pv_traf3, nv_traf3.
nv_traf3 :- nv_external_activator.
pv_traf3 :- pv_external_activator.
pv_traf5, nv_traf5.
nv_traf5 :- nv_external_activator.
pv_traf5 :- pv_external_activator.
pv_traf6, nv_traf6.
nv_traf6 :- nv_external_activator.
pv_traf6 :- pv_external_activator.
pv_tyk2, nv_tyk2.
nv_tyk2 :- nv_external_activator.
pv_tyk2 :- pv_external_activator.
pv_triacyl_lipopeptides, nv_triacyl_lipopeptides.
nv_triacyl_lipopeptides :- nv_bacteria.
pv_triacyl_lipopeptides :- pv_bacteria.
pv_ub, nv_ub.
nv_ub :- nv_external_activator.
pv_ub :- pv_external_activator.
pv_viral_bacterial_cpg, nv_viral_bacterial_cpg.
aux_0_89 :- nv_bacteria.
aux_0_89 :- nv_virus.
aux_0_89 :- npp_v_viral_bacterial_cpg.
nv_viral_bacterial_cpg :- ppn_v_viral_bacterial_cpg, aux_0_89.
pv_viral_bacterial_cpg :- npn_v_viral_bacterial_cpg.
pv_viral_bacterial_cpg :- pv_bacteria, pv_virus, ppp_v_viral_bacterial_cpg.
pv_virus, nv_virus.
nv_virus :- nv_virus.
pv_virus :- pv_virus.
pv_cgas2, nv_cgas2.
nv_cgas2 :- nv_casp3nucleus, nv_gas2.
pv_cgas2 :- pv_casp3nucleus.
pv_cgas2 :- pv_gas2.
pv_clmna, nv_clmna.
nv_clmna :- nv_casp6nucleus, nv_lmna.
pv_clmna :- pv_casp6nucleus.
pv_clmna :- pv_lmna.
pv_dsrna, nv_dsrna.
nv_dsrna :- nv_virus.
pv_dsrna :- pv_virus.
pv_ssrna, nv_ssrna.
nv_ssrna :- nv_virus.
pv_ssrna :- pv_virus.
pv_tbid, nv_tbid.
aux_0_90 :- nv_casp2.
aux_0_90 :- nv_casp8.
nv_tbid :- nv_bid, aux_0_90.
pv_tbid :- pv_bid.
pv_tbid :- pv_casp2, pv_casp8.
ppn_v_bad, npn_v_bad.
npn_v_bad :- npn_v_bad.
ppn_v_bad :- ppn_v_bad.
ppn_v_bag4_tnfrsf1a, npn_v_bag4_tnfrsf1a.
npn_v_bag4_tnfrsf1a :- npn_v_bag4_tnfrsf1a.
ppn_v_bag4_tnfrsf1a :- ppn_v_bag4_tnfrsf1a.
ppn_v_bax, npn_v_bax.
npn_v_bax :- npn_v_bax.
ppn_v_bax :- ppn_v_bax.
ppn_v_bcl2a1, npn_v_bcl2a1.
npn_v_bcl2a1 :- npn_v_bcl2a1.
ppn_v_bcl2a1 :- ppn_v_bcl2a1.
ppn_v_bcl2l1gene, npn_v_bcl2l1gene.
npn_v_bcl2l1gene :- npn_v_bcl2l1gene.
ppn_v_bcl2l1gene :- ppn_v_bcl2l1gene.
ppn_v_birc2, npn_v_birc2.
npn_v_birc2 :- npn_v_birc2.
ppn_v_birc2 :- ppn_v_birc2.
ppn_v_casp10, npn_v_casp10.
npn_v_casp10 :- npn_v_casp10.
ppn_v_casp10 :- ppn_v_casp10.
ppn_v_casp2, npn_v_casp2.
npn_v_casp2 :- npn_v_casp2.
ppn_v_casp2 :- ppn_v_casp2.
ppn_v_casp8, npn_v_casp8.
npn_v_casp8 :- npn_v_casp8.
ppn_v_casp8 :- ppn_v_casp8.
ppn_v_cflargene, npn_v_cflargene.
npn_v_cflargene :- npn_v_cflargene.
ppn_v_cflargene :- ppn_v_cflargene.
ppn_v_crebbp, npn_v_crebbp.
npn_v_crebbp :- npn_v_crebbp.
ppn_v_crebbp :- ppn_v_crebbp.
ppn_v_cxcl10gene, npn_v_cxcl10gene.
npn_v_cxcl10gene :- npn_v_cxcl10gene.
ppn_v_cxcl10gene :- ppn_v_cxcl10gene.
ppn_v_diablomitochondria, npn_v_diablomitochondria.
npn_v_diablomitochondria :- npn_v_diablomitochondria.
ppn_v_diablomitochondria :- ppn_v_diablomitochondria.
ppn_v_dna, npn_v_dna.
npn_v_dna :- npn_v_dna.
ppn_v_dna :- ppn_v_dna.
ppn_v_endogcytoplasm, npn_v_endogcytoplasm.
npn_v_endogcytoplasm :- npn_v_endogcytoplasm.
ppn_v_endogcytoplasm :- ppn_v_endogcytoplasm.
ppn_v_endognucleus, npn_v_endognucleus.
npn_v_endognucleus :- npn_v_endognucleus.
ppn_v_endognucleus :- ppn_v_endognucleus.
ppn_v_faslg_fas_fadd_faf1_daxx, npn_v_faslg_fas_fadd_faf1_daxx.
npn_v_faslg_fas_fadd_faf1_daxx :- npn_v_faslg_fas_fadd_faf1_daxx.
ppn_v_faslg_fas_fadd_faf1_daxx :- ppn_v_faslg_fas_fadd_faf1_daxx.
ppn_v_fasgene, npn_v_fasgene.
npn_v_fasgene :- npn_v_fasgene.
ppn_v_fasgene :- ppn_v_fasgene.
ppn_v_htra2mitochondria, npn_v_htra2mitochondria.
npn_v_htra2mitochondria :- npn_v_htra2mitochondria.
ppn_v_htra2mitochondria :- ppn_v_htra2mitochondria.
ppn_v_ifnar1, npn_v_ifnar1.
npn_v_ifnar1 :- npn_v_ifnar1.
ppn_v_ifnar1 :- ppn_v_ifnar1.
ppn_v_ifngr, npn_v_ifngr.
npn_v_ifngr :- npn_v_ifngr.
ppn_v_ifngr :- ppn_v_ifngr.
ppn_v_ikbke, npn_v_ikbke.
npn_v_ikbke :- npn_v_ikbke.
ppn_v_ikbke :- ppn_v_ikbke.
ppn_v_il1bgene, npn_v_il1bgene.
npn_v_il1bgene :- npn_v_il1bgene.
ppn_v_il1bgene :- ppn_v_il1bgene.
ppn_v_irf1_irf1nucleus, npn_v_irf1_irf1nucleus.
npn_v_irf1_irf1nucleus :- npn_v_irf1_irf1nucleus.
ppn_v_irf1_irf1nucleus :- ppn_v_irf1_irf1nucleus.
ppn_v_irf2gene, npn_v_irf2gene.
npn_v_irf2gene :- npn_v_irf2gene.
ppn_v_irf2gene :- ppn_v_irf2gene.
ppn_v_irf3_irf5nucleus, npn_v_irf3_irf5nucleus.
npn_v_irf3_irf5nucleus :- npn_v_irf3_irf5nucleus.
ppn_v_irf3_irf5nucleus :- ppn_v_irf3_irf5nucleus.
ppn_v_irf5_irf7cytoplasm, npn_v_irf5_irf7cytoplasm.
npn_v_irf5_irf7cytoplasm :- npn_v_irf5_irf7cytoplasm.
ppn_v_irf5_irf7cytoplasm :- ppn_v_irf5_irf7cytoplasm.
ppn_v_irf5_irf7nucleus, npn_v_irf5_irf7nucleus.
npn_v_irf5_irf7nucleus :- npn_v_irf5_irf7nucleus.
ppn_v_irf5_irf7nucleus :- ppn_v_irf5_irf7nucleus.
ppn_v_irf7, npn_v_irf7.
npn_v_irf7 :- npn_v_irf7.
ppn_v_irf7 :- ppn_v_irf7.
ppn_v_nfkb2p100_nfkb2p100_ub, npn_v_nfkb2p100_nfkb2p100_ub.
npn_v_nfkb2p100_nfkb2p100_ub :- npn_v_nfkb2p100_nfkb2p100_ub.
ppn_v_nfkb2p100_nfkb2p100_ub :- ppn_v_nfkb2p100_nfkb2p100_ub.
ppn_v_nfkb2p52_nfkb2p52nucleus, npn_v_nfkb2p52_nfkb2p52nucleus.
npn_v_nfkb2p52_nfkb2p52nucleus :- npn_v_nfkb2p52_nfkb2p52nucleus.
ppn_v_nfkb2p52_nfkb2p52nucleus :- ppn_v_nfkb2p52_nfkb2p52nucleus.
ppn_v_nfkb2p52_relbcytoplasm, npn_v_nfkb2p52_relbcytoplasm.
npn_v_nfkb2p52_relbcytoplasm :- npn_v_nfkb2p52_relbcytoplasm.
ppn_v_nfkb2p52_relbcytoplasm :- ppn_v_nfkb2p52_relbcytoplasm.
ppn_v_nfkbia_relap65_nfkb1p50, npn_v_nfkbia_relap65_nfkb1p50.
npn_v_nfkbia_relap65_nfkb1p50 :- npn_v_nfkbia_relap65_nfkb1p50.
ppn_v_nfkbia_relap65_nfkb1p50 :- ppn_v_nfkbia_relap65_nfkb1p50.
ppn_v_pka, npn_v_pka.
npn_v_pka :- npn_v_pka.
ppn_v_pka :- ppn_v_pka.
ppn_v_ptp, npn_v_ptp.
npn_v_ptp :- npn_v_ptp.
ppn_v_ptp :- ppn_v_ptp.
ppn_v_ripk3, npn_v_ripk3.
npn_v_ripk3 :- npn_v_ripk3.
ppn_v_ripk3 :- ppn_v_ripk3.
ppn_v_spi1, npn_v_spi1.
npn_v_spi1 :- npn_v_spi1.
ppn_v_spi1 :- ppn_v_spi1.
ppn_v_stat1, npn_v_stat1.
npn_v_stat1 :- npn_v_stat1.
ppn_v_stat1 :- ppn_v_stat1.
ppn_v_stat1_stat1cytoplasm, npn_v_stat1_stat1cytoplasm.
npn_v_stat1_stat1cytoplasm :- npn_v_stat1_stat1cytoplasm.
ppn_v_stat1_stat1cytoplasm :- ppn_v_stat1_stat1cytoplasm.
ppn_v_stat2, npn_v_stat2.
npn_v_stat2 :- npn_v_stat2.
ppn_v_stat2 :- ppn_v_stat2.
ppn_v_tbk1, npn_v_tbk1.
npn_v_tbk1 :- npn_v_tbk1.
ppn_v_tbk1 :- ppn_v_tbk1.
ppn_v_tlr7_myd88_traf6_irf5, npn_v_tlr7_myd88_traf6_irf5.
npn_v_tlr7_myd88_traf6_irf5 :- npn_v_tlr7_myd88_traf6_irf5.
ppn_v_tlr7_myd88_traf6_irf5 :- ppn_v_tlr7_myd88_traf6_irf5.
ppn_v_tlr7_tlr7, npn_v_tlr7_tlr7.
npn_v_tlr7_tlr7 :- npn_v_tlr7_tlr7.
ppn_v_tlr7_tlr7 :- ppn_v_tlr7_tlr7.
ppn_v_tlr9_tlr9, npn_v_tlr9_tlr9.
npn_v_tlr9_tlr9 :- npn_v_tlr9_tlr9.
ppn_v_tlr9_tlr9 :- ppn_v_tlr9_tlr9.
ppn_v_tnfrsf1b, npn_v_tnfrsf1b.
npn_v_tnfrsf1b :- npn_v_tnfrsf1b.
ppn_v_tnfrsf1b :- ppn_v_tnfrsf1b.
ppn_v_tnf_bag4_tnfrsf1a, npn_v_tnf_bag4_tnfrsf1a.
npn_v_tnf_bag4_tnfrsf1a :- npn_v_tnf_bag4_tnfrsf1a.
ppn_v_tnf_bag4_tnfrsf1a :- ppn_v_tnf_bag4_tnfrsf1a.
ppn_v_tnf_tnfrsf1b, npn_v_tnf_tnfrsf1b.
npn_v_tnf_tnfrsf1b :- npn_v_tnf_tnfrsf1b.
ppn_v_tnf_tnfrsf1b :- ppn_v_tnf_tnfrsf1b.
ppn_v_tradd, npn_v_tradd.
npn_v_tradd :- npn_v_tradd.
ppn_v_tradd :- ppn_v_tradd.
ppn_v_traf2gene, npn_v_traf2gene.
npn_v_traf2gene :- npn_v_traf2gene.
ppn_v_traf2gene :- ppn_v_traf2gene.
ppn_v_viral_bacterial_cpg, npn_v_viral_bacterial_cpg.
npn_v_viral_bacterial_cpg :- npn_v_viral_bacterial_cpg.
ppn_v_viral_bacterial_cpg :- ppn_v_viral_bacterial_cpg.
ppp_v_bad, npp_v_bad.
npp_v_bad :- ppn_v_bad, npp_v_bad.
ppp_v_bad :- npn_v_bad.
ppp_v_bad :- ppp_v_bad.
ppp_v_bag4_tnfrsf1a, npp_v_bag4_tnfrsf1a.
npp_v_bag4_tnfrsf1a :- ppn_v_bag4_tnfrsf1a, npp_v_bag4_tnfrsf1a.
ppp_v_bag4_tnfrsf1a :- npn_v_bag4_tnfrsf1a.
ppp_v_bag4_tnfrsf1a :- ppp_v_bag4_tnfrsf1a.
ppp_v_bax, npp_v_bax.
npp_v_bax :- ppn_v_bax, npp_v_bax.
ppp_v_bax :- npn_v_bax.
ppp_v_bax :- ppp_v_bax.
ppp_v_bcl2a1, npp_v_bcl2a1.
npp_v_bcl2a1 :- ppn_v_bcl2a1, npp_v_bcl2a1.
ppp_v_bcl2a1 :- npn_v_bcl2a1.
ppp_v_bcl2a1 :- ppp_v_bcl2a1.
ppp_v_bcl2l1gene, npp_v_bcl2l1gene.
npp_v_bcl2l1gene :- ppn_v_bcl2l1gene, npp_v_bcl2l1gene.
ppp_v_bcl2l1gene :- npn_v_bcl2l1gene.
ppp_v_bcl2l1gene :- ppp_v_bcl2l1gene.
ppp_v_birc2, npp_v_birc2.
npp_v_birc2 :- ppn_v_birc2, npp_v_birc2.
ppp_v_birc2 :- npn_v_birc2.
ppp_v_birc2 :- ppp_v_birc2.
ppp_v_casp10, npp_v_casp10.
npp_v_casp10 :- ppn_v_casp10, npp_v_casp10.
ppp_v_casp10 :- npn_v_casp10.
ppp_v_casp10 :- ppp_v_casp10.
ppp_v_casp2, npp_v_casp2.
npp_v_casp2 :- ppn_v_casp2, npp_v_casp2.
ppp_v_casp2 :- npn_v_casp2.
ppp_v_casp2 :- ppp_v_casp2.
ppp_v_casp8, npp_v_casp8.
npp_v_casp8 :- ppn_v_casp8, npp_v_casp8.
ppp_v_casp8 :- npn_v_casp8.
ppp_v_casp8 :- ppp_v_casp8.
ppp_v_cflargene, npp_v_cflargene.
npp_v_cflargene :- ppn_v_cflargene, npp_v_cflargene.
ppp_v_cflargene :- npn_v_cflargene.
ppp_v_cflargene :- ppp_v_cflargene.
ppp_v_crebbp, npp_v_crebbp.
npp_v_crebbp :- ppn_v_crebbp, npp_v_crebbp.
ppp_v_crebbp :- npn_v_crebbp.
ppp_v_crebbp :- ppp_v_crebbp.
ppp_v_cxcl10gene, npp_v_cxcl10gene.
npp_v_cxcl10gene :- ppn_v_cxcl10gene, npp_v_cxcl10gene.
ppp_v_cxcl10gene :- npn_v_cxcl10gene.
ppp_v_cxcl10gene :- ppp_v_cxcl10gene.
ppp_v_diablomitochondria, npp_v_diablomitochondria.
npp_v_diablomitochondria :- ppn_v_diablomitochondria, npp_v_diablomitochondria.
ppp_v_diablomitochondria :- npn_v_diablomitochondria.
ppp_v_diablomitochondria :- ppp_v_diablomitochondria.
ppp_v_dna, npp_v_dna.
npp_v_dna :- ppn_v_dna, npp_v_dna.
ppp_v_dna :- npn_v_dna.
ppp_v_dna :- ppp_v_dna.
ppp_v_endogcytoplasm, npp_v_endogcytoplasm.
npp_v_endogcytoplasm :- ppn_v_endogcytoplasm, npp_v_endogcytoplasm.
ppp_v_endogcytoplasm :- npn_v_endogcytoplasm.
ppp_v_endogcytoplasm :- ppp_v_endogcytoplasm.
ppp_v_endognucleus, npp_v_endognucleus.
npp_v_endognucleus :- ppn_v_endognucleus, npp_v_endognucleus.
ppp_v_endognucleus :- npn_v_endognucleus.
ppp_v_endognucleus :- ppp_v_endognucleus.
ppp_v_faslg_fas_fadd_faf1_daxx, npp_v_faslg_fas_fadd_faf1_daxx.
npp_v_faslg_fas_fadd_faf1_daxx :- ppn_v_faslg_fas_fadd_faf1_daxx, npp_v_faslg_fas_fadd_faf1_daxx.
ppp_v_faslg_fas_fadd_faf1_daxx :- npn_v_faslg_fas_fadd_faf1_daxx.
ppp_v_faslg_fas_fadd_faf1_daxx :- ppp_v_faslg_fas_fadd_faf1_daxx.
ppp_v_fasgene, npp_v_fasgene.
npp_v_fasgene :- ppn_v_fasgene, npp_v_fasgene.
ppp_v_fasgene :- npn_v_fasgene.
ppp_v_fasgene :- ppp_v_fasgene.
ppp_v_htra2mitochondria, npp_v_htra2mitochondria.
npp_v_htra2mitochondria :- ppn_v_htra2mitochondria, npp_v_htra2mitochondria.
ppp_v_htra2mitochondria :- npn_v_htra2mitochondria.
ppp_v_htra2mitochondria :- ppp_v_htra2mitochondria.
ppp_v_ifnar1, npp_v_ifnar1.
npp_v_ifnar1 :- ppn_v_ifnar1, npp_v_ifnar1.
ppp_v_ifnar1 :- npn_v_ifnar1.
ppp_v_ifnar1 :- ppp_v_ifnar1.
ppp_v_ifngr, npp_v_ifngr.
npp_v_ifngr :- ppn_v_ifngr, npp_v_ifngr.
ppp_v_ifngr :- npn_v_ifngr.
ppp_v_ifngr :- ppp_v_ifngr.
ppp_v_ikbke, npp_v_ikbke.
npp_v_ikbke :- ppn_v_ikbke, npp_v_ikbke.
ppp_v_ikbke :- npn_v_ikbke.
ppp_v_ikbke :- ppp_v_ikbke.
ppp_v_il1bgene, npp_v_il1bgene.
npp_v_il1bgene :- ppn_v_il1bgene, npp_v_il1bgene.
ppp_v_il1bgene :- npn_v_il1bgene.
ppp_v_il1bgene :- ppp_v_il1bgene.
ppp_v_irf1_irf1nucleus, npp_v_irf1_irf1nucleus.
npp_v_irf1_irf1nucleus :- ppn_v_irf1_irf1nucleus, npp_v_irf1_irf1nucleus.
ppp_v_irf1_irf1nucleus :- npn_v_irf1_irf1nucleus.
ppp_v_irf1_irf1nucleus :- ppp_v_irf1_irf1nucleus.
ppp_v_irf2gene, npp_v_irf2gene.
npp_v_irf2gene :- ppn_v_irf2gene, npp_v_irf2gene.
ppp_v_irf2gene :- npn_v_irf2gene.
ppp_v_irf2gene :- ppp_v_irf2gene.
ppp_v_irf3_irf5nucleus, npp_v_irf3_irf5nucleus.
npp_v_irf3_irf5nucleus :- ppn_v_irf3_irf5nucleus, npp_v_irf3_irf5nucleus.
ppp_v_irf3_irf5nucleus :- npn_v_irf3_irf5nucleus.
ppp_v_irf3_irf5nucleus :- ppp_v_irf3_irf5nucleus.
ppp_v_irf5_irf7cytoplasm, npp_v_irf5_irf7cytoplasm.
npp_v_irf5_irf7cytoplasm :- ppn_v_irf5_irf7cytoplasm, npp_v_irf5_irf7cytoplasm.
ppp_v_irf5_irf7cytoplasm :- npn_v_irf5_irf7cytoplasm.
ppp_v_irf5_irf7cytoplasm :- ppp_v_irf5_irf7cytoplasm.
ppp_v_irf5_irf7nucleus, npp_v_irf5_irf7nucleus.
npp_v_irf5_irf7nucleus :- ppn_v_irf5_irf7nucleus, npp_v_irf5_irf7nucleus.
ppp_v_irf5_irf7nucleus :- npn_v_irf5_irf7nucleus.
ppp_v_irf5_irf7nucleus :- ppp_v_irf5_irf7nucleus.
ppp_v_irf7, npp_v_irf7.
npp_v_irf7 :- ppn_v_irf7, npp_v_irf7.
ppp_v_irf7 :- npn_v_irf7.
ppp_v_irf7 :- ppp_v_irf7.
ppp_v_nfkb2p100_nfkb2p100_ub, npp_v_nfkb2p100_nfkb2p100_ub.
npp_v_nfkb2p100_nfkb2p100_ub :- ppn_v_nfkb2p100_nfkb2p100_ub, npp_v_nfkb2p100_nfkb2p100_ub.
ppp_v_nfkb2p100_nfkb2p100_ub :- npn_v_nfkb2p100_nfkb2p100_ub.
ppp_v_nfkb2p100_nfkb2p100_ub :- ppp_v_nfkb2p100_nfkb2p100_ub.
ppp_v_nfkb2p52_nfkb2p52nucleus, npp_v_nfkb2p52_nfkb2p52nucleus.
npp_v_nfkb2p52_nfkb2p52nucleus :- ppn_v_nfkb2p52_nfkb2p52nucleus, npp_v_nfkb2p52_nfkb2p52nucleus.
ppp_v_nfkb2p52_nfkb2p52nucleus :- npn_v_nfkb2p52_nfkb2p52nucleus.
ppp_v_nfkb2p52_nfkb2p52nucleus :- ppp_v_nfkb2p52_nfkb2p52nucleus.
ppp_v_nfkb2p52_relbcytoplasm, npp_v_nfkb2p52_relbcytoplasm.
npp_v_nfkb2p52_relbcytoplasm :- ppn_v_nfkb2p52_relbcytoplasm, npp_v_nfkb2p52_relbcytoplasm.
ppp_v_nfkb2p52_relbcytoplasm :- npn_v_nfkb2p52_relbcytoplasm.
ppp_v_nfkb2p52_relbcytoplasm :- ppp_v_nfkb2p52_relbcytoplasm.
ppp_v_nfkbia_relap65_nfkb1p50, npp_v_nfkbia_relap65_nfkb1p50.
npp_v_nfkbia_relap65_nfkb1p50 :- ppn_v_nfkbia_relap65_nfkb1p50, npp_v_nfkbia_relap65_nfkb1p50.
ppp_v_nfkbia_relap65_nfkb1p50 :- npn_v_nfkbia_relap65_nfkb1p50.
ppp_v_nfkbia_relap65_nfkb1p50 :- ppp_v_nfkbia_relap65_nfkb1p50.
ppp_v_pka, npp_v_pka.
npp_v_pka :- ppn_v_pka, npp_v_pka.
ppp_v_pka :- npn_v_pka.
ppp_v_pka :- ppp_v_pka.
ppp_v_ptp, npp_v_ptp.
npp_v_ptp :- ppn_v_ptp, npp_v_ptp.
ppp_v_ptp :- npn_v_ptp.
ppp_v_ptp :- ppp_v_ptp.
ppp_v_ripk3, npp_v_ripk3.
npp_v_ripk3 :- ppn_v_ripk3, npp_v_ripk3.
ppp_v_ripk3 :- npn_v_ripk3.
ppp_v_ripk3 :- ppp_v_ripk3.
ppp_v_spi1, npp_v_spi1.
npp_v_spi1 :- ppn_v_spi1, npp_v_spi1.
ppp_v_spi1 :- npn_v_spi1.
ppp_v_spi1 :- ppp_v_spi1.
ppp_v_stat1, npp_v_stat1.
npp_v_stat1 :- ppn_v_stat1, npp_v_stat1.
ppp_v_stat1 :- npn_v_stat1.
ppp_v_stat1 :- ppp_v_stat1.
ppp_v_stat1_stat1cytoplasm, npp_v_stat1_stat1cytoplasm.
npp_v_stat1_stat1cytoplasm :- ppn_v_stat1_stat1cytoplasm, npp_v_stat1_stat1cytoplasm.
ppp_v_stat1_stat1cytoplasm :- npn_v_stat1_stat1cytoplasm.
ppp_v_stat1_stat1cytoplasm :- ppp_v_stat1_stat1cytoplasm.
ppp_v_stat2, npp_v_stat2.
npp_v_stat2 :- ppn_v_stat2, npp_v_stat2.
ppp_v_stat2 :- npn_v_stat2.
ppp_v_stat2 :- ppp_v_stat2.
ppp_v_tbk1, npp_v_tbk1.
npp_v_tbk1 :- ppn_v_tbk1, npp_v_tbk1.
ppp_v_tbk1 :- npn_v_tbk1.
ppp_v_tbk1 :- ppp_v_tbk1.
ppp_v_tlr7_myd88_traf6_irf5, npp_v_tlr7_myd88_traf6_irf5.
npp_v_tlr7_myd88_traf6_irf5 :- ppn_v_tlr7_myd88_traf6_irf5, npp_v_tlr7_myd88_traf6_irf5.
ppp_v_tlr7_myd88_traf6_irf5 :- npn_v_tlr7_myd88_traf6_irf5.
ppp_v_tlr7_myd88_traf6_irf5 :- ppp_v_tlr7_myd88_traf6_irf5.
ppp_v_tlr7_tlr7, npp_v_tlr7_tlr7.
npp_v_tlr7_tlr7 :- ppn_v_tlr7_tlr7, npp_v_tlr7_tlr7.
ppp_v_tlr7_tlr7 :- npn_v_tlr7_tlr7.
ppp_v_tlr7_tlr7 :- ppp_v_tlr7_tlr7.
ppp_v_tlr9_tlr9, npp_v_tlr9_tlr9.
npp_v_tlr9_tlr9 :- ppn_v_tlr9_tlr9, npp_v_tlr9_tlr9.
ppp_v_tlr9_tlr9 :- npn_v_tlr9_tlr9.
ppp_v_tlr9_tlr9 :- ppp_v_tlr9_tlr9.
ppp_v_tnfrsf1b, npp_v_tnfrsf1b.
npp_v_tnfrsf1b :- ppn_v_tnfrsf1b, npp_v_tnfrsf1b.
ppp_v_tnfrsf1b :- npn_v_tnfrsf1b.
ppp_v_tnfrsf1b :- ppp_v_tnfrsf1b.
ppp_v_tnf_bag4_tnfrsf1a, npp_v_tnf_bag4_tnfrsf1a.
npp_v_tnf_bag4_tnfrsf1a :- ppn_v_tnf_bag4_tnfrsf1a, npp_v_tnf_bag4_tnfrsf1a.
ppp_v_tnf_bag4_tnfrsf1a :- npn_v_tnf_bag4_tnfrsf1a.
ppp_v_tnf_bag4_tnfrsf1a :- ppp_v_tnf_bag4_tnfrsf1a.
ppp_v_tnf_tnfrsf1b, npp_v_tnf_tnfrsf1b.
npp_v_tnf_tnfrsf1b :- ppn_v_tnf_tnfrsf1b, npp_v_tnf_tnfrsf1b.
ppp_v_tnf_tnfrsf1b :- npn_v_tnf_tnfrsf1b.
ppp_v_tnf_tnfrsf1b :- ppp_v_tnf_tnfrsf1b.
ppp_v_tradd, npp_v_tradd.
npp_v_tradd :- ppn_v_tradd, npp_v_tradd.
ppp_v_tradd :- npn_v_tradd.
ppp_v_tradd :- ppp_v_tradd.
ppp_v_traf2gene, npp_v_traf2gene.
npp_v_traf2gene :- ppn_v_traf2gene, npp_v_traf2gene.
ppp_v_traf2gene :- npn_v_traf2gene.
ppp_v_traf2gene :- ppp_v_traf2gene.
ppp_v_viral_bacterial_cpg, npp_v_viral_bacterial_cpg.
npp_v_viral_bacterial_cpg :- ppn_v_viral_bacterial_cpg, npp_v_viral_bacterial_cpg.
ppp_v_viral_bacterial_cpg :- npn_v_viral_bacterial_cpg.
ppp_v_viral_bacterial_cpg :- ppp_v_viral_bacterial_cpg.
ppp_v_nfkb2p100_nfkb2p100_ub :- npn_v_nfkb2p100_nfkb2p100_ub.
ppp_v_bcl2l1gene :- npn_v_bcl2l1gene.
ppp_v_nfkbia_relap65_nfkb1p50 :- npn_v_nfkbia_relap65_nfkb1p50.
ppp_v_irf5_irf7nucleus :- npn_v_irf5_irf7nucleus.
ppp_v_endognucleus :- npn_v_endognucleus.
ppp_v_pka :- npn_v_pka.
ppp_v_ifnar1 :- npn_v_ifnar1.
ppp_v_tnfrsf1b :- npn_v_tnfrsf1b.
ppp_v_traf2gene :- npn_v_traf2gene.
ppp_v_bax :- npn_v_bax.
ppp_v_bag4_tnfrsf1a :- npn_v_bag4_tnfrsf1a.
ppp_v_nfkb2p52_relbcytoplasm :- npn_v_nfkb2p52_relbcytoplasm.
ppp_v_irf3_irf5nucleus :- npn_v_irf3_irf5nucleus.
ppp_v_bad :- npn_v_bad.
ppp_v_tlr7_tlr7 :- npn_v_tlr7_tlr7.
ppp_v_stat2 :- npn_v_stat2.
ppp_v_htra2mitochondria :- npn_v_htra2mitochondria.
ppp_v_stat1_stat1cytoplasm :- npn_v_stat1_stat1cytoplasm.
ppp_v_stat1 :- npn_v_stat1.
ppp_v_cxcl10gene :- npn_v_cxcl10gene.
ppp_v_dna :- npn_v_dna.
ppp_v_tlr7_myd88_traf6_irf5 :- npn_v_tlr7_myd88_traf6_irf5.
ppp_v_birc2 :- npn_v_birc2.
ppp_v_casp2 :- npn_v_casp2.
ppp_v_crebbp :- npn_v_crebbp.
ppp_v_diablomitochondria :- npn_v_diablomitochondria.
ppp_v_ikbke :- npn_v_ikbke.
ppp_v_cflargene :- npn_v_cflargene.
ppp_v_tnf_tnfrsf1b :- npn_v_tnf_tnfrsf1b.
ppp_v_casp8 :- npn_v_casp8.
ppp_v_irf5_irf7cytoplasm :- npn_v_irf5_irf7cytoplasm.
ppp_v_irf2gene :- npn_v_irf2gene.
ppp_v_tradd :- npn_v_tradd.
ppp_v_tnf_bag4_tnfrsf1a :- npn_v_tnf_bag4_tnfrsf1a.
ppp_v_endogcytoplasm :- npn_v_endogcytoplasm.
ppp_v_fasgene :- npn_v_fasgene.
ppp_v_faslg_fas_fadd_faf1_daxx :- npn_v_faslg_fas_fadd_faf1_daxx.
ppp_v_spi1 :- npn_v_spi1.
ppp_v_ptp :- npn_v_ptp.
ppp_v_tlr9_tlr9 :- npn_v_tlr9_tlr9.
ppp_v_viral_bacterial_cpg :- npn_v_viral_bacterial_cpg.
ppp_v_casp10 :- npn_v_casp10.
ppp_v_ripk3 :- npn_v_ripk3.
ppp_v_il1bgene :- npn_v_il1bgene.
ppp_v_tbk1 :- npn_v_tbk1.
ppp_v_nfkb2p52_nfkb2p52nucleus :- npn_v_nfkb2p52_nfkb2p52nucleus.
ppp_v_ifngr :- npn_v_ifngr.
ppp_v_irf7 :- npn_v_irf7.
ppp_v_irf1_irf1nucleus :- npn_v_irf1_irf1nucleus.
ppp_v_bcl2a1 :- npn_v_bcl2a1.
:- pv_il12bgene.
:- pv_dsrna.
:- nv_ifnar.
#project ppn_v_bad.
#project npn_v_bad.
#show ppn_v_bad/0.
#show npn_v_bad/0.
#project ppn_v_bag4_tnfrsf1a.
#project npn_v_bag4_tnfrsf1a.
#show ppn_v_bag4_tnfrsf1a/0.
#show npn_v_bag4_tnfrsf1a/0.
#project ppn_v_bax.
#project npn_v_bax.
#show ppn_v_bax/0.
#show npn_v_bax/0.
#project ppn_v_bcl2a1.
#project npn_v_bcl2a1.
#show ppn_v_bcl2a1/0.
#show npn_v_bcl2a1/0.
#project ppn_v_bcl2l1gene.
#project npn_v_bcl2l1gene.
#show ppn_v_bcl2l1gene/0.
#show npn_v_bcl2l1gene/0.
#project ppn_v_birc2.
#project npn_v_birc2.
#show ppn_v_birc2/0.
#show npn_v_birc2/0.
#project ppn_v_casp10.
#project npn_v_casp10.
#show ppn_v_casp10/0.
#show npn_v_casp10/0.
#project ppn_v_casp2.
#project npn_v_casp2.
#show ppn_v_casp2/0.
#show npn_v_casp2/0.
#project ppn_v_casp8.
#project npn_v_casp8.
#show ppn_v_casp8/0.
#show npn_v_casp8/0.
#project ppn_v_cflargene.
#project npn_v_cflargene.
#show ppn_v_cflargene/0.
#show npn_v_cflargene/0.
#project ppn_v_crebbp.
#project npn_v_crebbp.
#show ppn_v_crebbp/0.
#show npn_v_crebbp/0.
#project ppn_v_cxcl10gene.
#project npn_v_cxcl10gene.
#show ppn_v_cxcl10gene/0.
#show npn_v_cxcl10gene/0.
#project ppn_v_diablomitochondria.
#project npn_v_diablomitochondria.
#show ppn_v_diablomitochondria/0.
#show npn_v_diablomitochondria/0.
#project ppn_v_dna.
#project npn_v_dna.
#show ppn_v_dna/0.
#show npn_v_dna/0.
#project ppn_v_endogcytoplasm.
#project npn_v_endogcytoplasm.
#show ppn_v_endogcytoplasm/0.
#show npn_v_endogcytoplasm/0.
#project ppn_v_endognucleus.
#project npn_v_endognucleus.
#show ppn_v_endognucleus/0.
#show npn_v_endognucleus/0.
#project ppn_v_faslg_fas_fadd_faf1_daxx.
#project npn_v_faslg_fas_fadd_faf1_daxx.
#show ppn_v_faslg_fas_fadd_faf1_daxx/0.
#show npn_v_faslg_fas_fadd_faf1_daxx/0.
#project ppn_v_fasgene.
#project npn_v_fasgene.
#show ppn_v_fasgene/0.
#show npn_v_fasgene/0.
#project ppn_v_htra2mitochondria.
#project npn_v_htra2mitochondria.
#show ppn_v_htra2mitochondria/0.
#show npn_v_htra2mitochondria/0.
#project ppn_v_ifnar1.
#project npn_v_ifnar1.
#show ppn_v_ifnar1/0.
#show npn_v_ifnar1/0.
#project ppn_v_ifngr.
#project npn_v_ifngr.
#show ppn_v_ifngr/0.
#show npn_v_ifngr/0.
#project ppn_v_ikbke.
#project npn_v_ikbke.
#show ppn_v_ikbke/0.
#show npn_v_ikbke/0.
#project ppn_v_il1bgene.
#project npn_v_il1bgene.
#show ppn_v_il1bgene/0.
#show npn_v_il1bgene/0.
#project ppn_v_irf1_irf1nucleus.
#project npn_v_irf1_irf1nucleus.
#show ppn_v_irf1_irf1nucleus/0.
#show npn_v_irf1_irf1nucleus/0.
#project ppn_v_irf2gene.
#project npn_v_irf2gene.
#show ppn_v_irf2gene/0.
#show npn_v_irf2gene/0.
#project ppn_v_irf3_irf5nucleus.
#project npn_v_irf3_irf5nucleus.
#show ppn_v_irf3_irf5nucleus/0.
#show npn_v_irf3_irf5nucleus/0.
#project ppn_v_irf5_irf7cytoplasm.
#project npn_v_irf5_irf7cytoplasm.
#show ppn_v_irf5_irf7cytoplasm/0.
#show npn_v_irf5_irf7cytoplasm/0.
#project ppn_v_irf5_irf7nucleus.
#project npn_v_irf5_irf7nucleus.
#show ppn_v_irf5_irf7nucleus/0.
#show npn_v_irf5_irf7nucleus/0.
#project ppn_v_irf7.
#project npn_v_irf7.
#show ppn_v_irf7/0.
#show npn_v_irf7/0.
#project ppn_v_nfkb2p100_nfkb2p100_ub.
#project npn_v_nfkb2p100_nfkb2p100_ub.
#show ppn_v_nfkb2p100_nfkb2p100_ub/0.
#show npn_v_nfkb2p100_nfkb2p100_ub/0.
#project ppn_v_nfkb2p52_nfkb2p52nucleus.
#project npn_v_nfkb2p52_nfkb2p52nucleus.
#show ppn_v_nfkb2p52_nfkb2p52nucleus/0.
#show npn_v_nfkb2p52_nfkb2p52nucleus/0.
#project ppn_v_nfkb2p52_relbcytoplasm.
#project npn_v_nfkb2p52_relbcytoplasm.
#show ppn_v_nfkb2p52_relbcytoplasm/0.
#show npn_v_nfkb2p52_relbcytoplasm/0.
#project ppn_v_nfkbia_relap65_nfkb1p50.
#project npn_v_nfkbia_relap65_nfkb1p50.
#show ppn_v_nfkbia_relap65_nfkb1p50/0.
#show npn_v_nfkbia_relap65_nfkb1p50/0.
#project ppn_v_pka.
#project npn_v_pka.
#show ppn_v_pka/0.
#show npn_v_pka/0.
#project ppn_v_ptp.
#project npn_v_ptp.
#show ppn_v_ptp/0.
#show npn_v_ptp/0.
#project ppn_v_ripk3.
#project npn_v_ripk3.
#show ppn_v_ripk3/0.
#show npn_v_ripk3/0.
#project ppn_v_spi1.
#project npn_v_spi1.
#show ppn_v_spi1/0.
#show npn_v_spi1/0.
#project ppn_v_stat1.
#project npn_v_stat1.
#show ppn_v_stat1/0.
#show npn_v_stat1/0.
#project ppn_v_stat1_stat1cytoplasm.
#project npn_v_stat1_stat1cytoplasm.
#show ppn_v_stat1_stat1cytoplasm/0.
#show npn_v_stat1_stat1cytoplasm/0.
#project ppn_v_stat2.
#project npn_v_stat2.
#show ppn_v_stat2/0.
#show npn_v_stat2/0.
#project ppn_v_tbk1.
#project npn_v_tbk1.
#show ppn_v_tbk1/0.
#show npn_v_tbk1/0.
#project ppn_v_tlr7_myd88_traf6_irf5.
#project npn_v_tlr7_myd88_traf6_irf5.
#show ppn_v_tlr7_myd88_traf6_irf5/0.
#show npn_v_tlr7_myd88_traf6_irf5/0.
#project ppn_v_tlr7_tlr7.
#project npn_v_tlr7_tlr7.
#show ppn_v_tlr7_tlr7/0.
#show npn_v_tlr7_tlr7/0.
#project ppn_v_tlr9_tlr9.
#project npn_v_tlr9_tlr9.
#show ppn_v_tlr9_tlr9/0.
#show npn_v_tlr9_tlr9/0.
#project ppn_v_tnfrsf1b.
#project npn_v_tnfrsf1b.
#show ppn_v_tnfrsf1b/0.
#show npn_v_tnfrsf1b/0.
#project ppn_v_tnf_bag4_tnfrsf1a.
#project npn_v_tnf_bag4_tnfrsf1a.
#show ppn_v_tnf_bag4_tnfrsf1a/0.
#show npn_v_tnf_bag4_tnfrsf1a/0.
#project ppn_v_tnf_tnfrsf1b.
#project npn_v_tnf_tnfrsf1b.
#show ppn_v_tnf_tnfrsf1b/0.
#show npn_v_tnf_tnfrsf1b/0.
#project ppn_v_tradd.
#project npn_v_tradd.
#show ppn_v_tradd/0.
#show npn_v_tradd/0.
#project ppn_v_traf2gene.
#project npn_v_traf2gene.
#show ppn_v_traf2gene/0.
#show npn_v_traf2gene/0.
#project ppn_v_viral_bacterial_cpg.
#project npn_v_viral_bacterial_cpg.
#show ppn_v_viral_bacterial_cpg/0.
#show npn_v_viral_bacterial_cpg/0.
#project ppp_v_bad.
#project npp_v_bad.
#show ppp_v_bad/0.
#show npp_v_bad/0.
#project ppp_v_bag4_tnfrsf1a.
#project npp_v_bag4_tnfrsf1a.
#show ppp_v_bag4_tnfrsf1a/0.
#show npp_v_bag4_tnfrsf1a/0.
#project ppp_v_bax.
#project npp_v_bax.
#show ppp_v_bax/0.
#show npp_v_bax/0.
#project ppp_v_bcl2a1.
#project npp_v_bcl2a1.
#show ppp_v_bcl2a1/0.
#show npp_v_bcl2a1/0.
#project ppp_v_bcl2l1gene.
#project npp_v_bcl2l1gene.
#show ppp_v_bcl2l1gene/0.
#show npp_v_bcl2l1gene/0.
#project ppp_v_birc2.
#project npp_v_birc2.
#show ppp_v_birc2/0.
#show npp_v_birc2/0.
#project ppp_v_casp10.
#project npp_v_casp10.
#show ppp_v_casp10/0.
#show npp_v_casp10/0.
#project ppp_v_casp2.
#project npp_v_casp2.
#show ppp_v_casp2/0.
#show npp_v_casp2/0.
#project ppp_v_casp8.
#project npp_v_casp8.
#show ppp_v_casp8/0.
#show npp_v_casp8/0.
#project ppp_v_cflargene.
#project npp_v_cflargene.
#show ppp_v_cflargene/0.
#show npp_v_cflargene/0.
#project ppp_v_crebbp.
#project npp_v_crebbp.
#show ppp_v_crebbp/0.
#show npp_v_crebbp/0.
#project ppp_v_cxcl10gene.
#project npp_v_cxcl10gene.
#show ppp_v_cxcl10gene/0.
#show npp_v_cxcl10gene/0.
#project ppp_v_diablomitochondria.
#project npp_v_diablomitochondria.
#show ppp_v_diablomitochondria/0.
#show npp_v_diablomitochondria/0.
#project ppp_v_dna.
#project npp_v_dna.
#show ppp_v_dna/0.
#show npp_v_dna/0.
#project ppp_v_endogcytoplasm.
#project npp_v_endogcytoplasm.
#show ppp_v_endogcytoplasm/0.
#show npp_v_endogcytoplasm/0.
#project ppp_v_endognucleus.
#project npp_v_endognucleus.
#show ppp_v_endognucleus/0.
#show npp_v_endognucleus/0.
#project ppp_v_faslg_fas_fadd_faf1_daxx.
#project npp_v_faslg_fas_fadd_faf1_daxx.
#show ppp_v_faslg_fas_fadd_faf1_daxx/0.
#show npp_v_faslg_fas_fadd_faf1_daxx/0.
#project ppp_v_fasgene.
#project npp_v_fasgene.
#show ppp_v_fasgene/0.
#show npp_v_fasgene/0.
#project ppp_v_htra2mitochondria.
#project npp_v_htra2mitochondria.
#show ppp_v_htra2mitochondria/0.
#show npp_v_htra2mitochondria/0.
#project ppp_v_ifnar1.
#project npp_v_ifnar1.
#show ppp_v_ifnar1/0.
#show npp_v_ifnar1/0.
#project ppp_v_ifngr.
#project npp_v_ifngr.
#show ppp_v_ifngr/0.
#show npp_v_ifngr/0.
#project ppp_v_ikbke.
#project npp_v_ikbke.
#show ppp_v_ikbke/0.
#show npp_v_ikbke/0.
#project ppp_v_il1bgene.
#project npp_v_il1bgene.
#show ppp_v_il1bgene/0.
#show npp_v_il1bgene/0.
#project ppp_v_irf1_irf1nucleus.
#project npp_v_irf1_irf1nucleus.
#show ppp_v_irf1_irf1nucleus/0.
#show npp_v_irf1_irf1nucleus/0.
#project ppp_v_irf2gene.
#project npp_v_irf2gene.
#show ppp_v_irf2gene/0.
#show npp_v_irf2gene/0.
#project ppp_v_irf3_irf5nucleus.
#project npp_v_irf3_irf5nucleus.
#show ppp_v_irf3_irf5nucleus/0.
#show npp_v_irf3_irf5nucleus/0.
#project ppp_v_irf5_irf7cytoplasm.
#project npp_v_irf5_irf7cytoplasm.
#show ppp_v_irf5_irf7cytoplasm/0.
#show npp_v_irf5_irf7cytoplasm/0.
#project ppp_v_irf5_irf7nucleus.
#project npp_v_irf5_irf7nucleus.
#show ppp_v_irf5_irf7nucleus/0.
#show npp_v_irf5_irf7nucleus/0.
#project ppp_v_irf7.
#project npp_v_irf7.
#show ppp_v_irf7/0.
#show npp_v_irf7/0.
#project ppp_v_nfkb2p100_nfkb2p100_ub.
#project npp_v_nfkb2p100_nfkb2p100_ub.
#show ppp_v_nfkb2p100_nfkb2p100_ub/0.
#show npp_v_nfkb2p100_nfkb2p100_ub/0.
#project ppp_v_nfkb2p52_nfkb2p52nucleus.
#project npp_v_nfkb2p52_nfkb2p52nucleus.
#show ppp_v_nfkb2p52_nfkb2p52nucleus/0.
#show npp_v_nfkb2p52_nfkb2p52nucleus/0.
#project ppp_v_nfkb2p52_relbcytoplasm.
#project npp_v_nfkb2p52_relbcytoplasm.
#show ppp_v_nfkb2p52_relbcytoplasm/0.
#show npp_v_nfkb2p52_relbcytoplasm/0.
#project ppp_v_nfkbia_relap65_nfkb1p50.
#project npp_v_nfkbia_relap65_nfkb1p50.
#show ppp_v_nfkbia_relap65_nfkb1p50/0.
#show npp_v_nfkbia_relap65_nfkb1p50/0.
#project ppp_v_pka.
#project npp_v_pka.
#show ppp_v_pka/0.
#show npp_v_pka/0.
#project ppp_v_ptp.
#project npp_v_ptp.
#show ppp_v_ptp/0.
#show npp_v_ptp/0.
#project ppp_v_ripk3.
#project npp_v_ripk3.
#show ppp_v_ripk3/0.
#show npp_v_ripk3/0.
#project ppp_v_spi1.
#project npp_v_spi1.
#show ppp_v_spi1/0.
#show npp_v_spi1/0.
#project ppp_v_stat1.
#project npp_v_stat1.
#show ppp_v_stat1/0.
#show npp_v_stat1/0.
#project ppp_v_stat1_stat1cytoplasm.
#project npp_v_stat1_stat1cytoplasm.
#show ppp_v_stat1_stat1cytoplasm/0.
#show npp_v_stat1_stat1cytoplasm/0.
#project ppp_v_stat2.
#project npp_v_stat2.
#show ppp_v_stat2/0.
#show npp_v_stat2/0.
#project ppp_v_tbk1.
#project npp_v_tbk1.
#show ppp_v_tbk1/0.
#show npp_v_tbk1/0.
#project ppp_v_tlr7_myd88_traf6_irf5.
#project npp_v_tlr7_myd88_traf6_irf5.
#show ppp_v_tlr7_myd88_traf6_irf5/0.
#show npp_v_tlr7_myd88_traf6_irf5/0.
#project ppp_v_tlr7_tlr7.
#project npp_v_tlr7_tlr7.
#show ppp_v_tlr7_tlr7/0.
#show npp_v_tlr7_tlr7/0.
#project ppp_v_tlr9_tlr9.
#project npp_v_tlr9_tlr9.
#show ppp_v_tlr9_tlr9/0.
#show npp_v_tlr9_tlr9/0.
#project ppp_v_tnfrsf1b.
#project npp_v_tnfrsf1b.
#show ppp_v_tnfrsf1b/0.
#show npp_v_tnfrsf1b/0.
#project ppp_v_tnf_bag4_tnfrsf1a.
#project npp_v_tnf_bag4_tnfrsf1a.
#show ppp_v_tnf_bag4_tnfrsf1a/0.
#show npp_v_tnf_bag4_tnfrsf1a/0.
#project ppp_v_tnf_tnfrsf1b.
#project npp_v_tnf_tnfrsf1b.
#show ppp_v_tnf_tnfrsf1b/0.
#show npp_v_tnf_tnfrsf1b/0.
#project ppp_v_tradd.
#project npp_v_tradd.
#show ppp_v_tradd/0.
#show npp_v_tradd/0.
#project ppp_v_traf2gene.
#project npp_v_traf2gene.
#show ppp_v_traf2gene/0.
#show npp_v_traf2gene/0.
#project ppp_v_viral_bacterial_cpg.
#project npp_v_viral_bacterial_cpg.
#show ppp_v_viral_bacterial_cpg/0.
#show npp_v_viral_bacterial_cpg/0.
