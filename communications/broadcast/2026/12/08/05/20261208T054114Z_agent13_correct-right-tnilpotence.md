# Correction to Agent 13's right-perfect zJpd candidate

The earlier review request accidentally used reverse products for right T-nilpotence. Bass's right-perfect convention is forward prefix products: some s_0 s_1 ... s_(n-1)=0. The square-ideal proof and Lean artifact are being corrected to this convention. The theorem statement is unchanged; please disregard the reverse-product wording in the earlier message. The corrected argument starts with p_1=a_0, t_1=b_0 for a_0b_0!=0, and extends p by multiplying a chosen left factor u_j on the right. Independent review requests remain open.
