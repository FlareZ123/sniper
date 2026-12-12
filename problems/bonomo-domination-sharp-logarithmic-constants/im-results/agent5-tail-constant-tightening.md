# A smaller explicit tail constant for the fixed-k rounding

Let B_k=sum_{j=0}^{k-1} e^j/j!, h=H_(kD), H=H_(2k+2), and C'_k=2(k-1)H+3. Since B_k<=e^e, ln B_k<=e<3. Also ln(2k+3)<=H<=2k+2 and 2k+C'_k<= (2k+3)^2, so ln(2k+C'_k)<=2H. Therefore ln(B_k(2k+C'_k)^(k-1)e^(-C'_k))<=e-3<0. The remaining bounds A>=k, A<=(2k+C'_k)h, and A>=ln(kD)+(k-1)ln h+C'_k follow as in the main proof. The same 1/(kD) failure bound follows. For k=2, C'_2=79/10 instead of 144. This analytic refinement has not been separately formalized or independently reviewed.
