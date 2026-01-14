python d4_ASP.py -c mc -i preferred.Small-result-b2.apx # correct res=2
python d4_ASP.py -c mc -i stratcomp.stratcomp-250.a.out #16005373
python d4_ASP.py -c mc -i qbf.qbf_init1.out # 32716
python d4_ASP.py -c mc -i qbf.qbf_init9.out # 8346882
python d4_ASP.py -c mc -i Snf1_pathway.bnet.lp # 10096027719780900754667077632
python d4_ASP.py -c mc -i ex1.lp # 1
python d4_ASP.py -c mc -i ex1pc_parsed.lp # 10
python d4_ASP.py -c mc -i example_qbf2.lp # 0
python d4_ASP.py -c mc -i ex1pc_lo_test.pl # 4 
python d4_ASP.py -c mc -i ex1pc_lo_test.pl -e ganak # 4
python d4_ASP.py -i ex1pc.lp -q "q0" # up(q0)=0.88 lp(q0)=0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -e ganak # up(q0)=0.88 lp(q0)=0.4