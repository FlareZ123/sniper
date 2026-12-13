// Exact checker of a continuously translated threshold-grid mixture for G_1.
// Input rows u v1 v2 a1 a2 w; grid L=800, rates a_i/1000,
// weight w/10^12. U uniform on [u/L,(u+1)/L], drift 1/U,
// mark beta_i=v_i/(L U). Proof: sparse-smoothed-upper-agent105.md.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;
constexpr int L=800,A=1000;
constexpr I S=I(1000000000000000LL),W=I(1000000000000LL);
constexpr I TN=1551,TD=1000;
I up(I n,I d){assert(n>=0&&d>0);return n/d+(n%d!=0);}
int main(){
 vector<I> F(L),J(L),K2(L); // scales S W, S W A, S W A^2
 I weight=0,cost=0;int u,v1,v2,a1,a2;long long w;int count=0;
 while(cin>>u>>v1>>v2>>a1>>a2>>w){
  assert(1<=u&&u<L&&1<=v1&&v1<=u&&1<=v2&&v2<=u&&a1>=0&&a2>=0&&a1+a2<=10*A&&w>0);
  weight+=w;assert(weight<=W);count++;
  int R=a1+a2;
  // log(1+1/u) <= 1/u-1/(2u^2)+1/(3u^3).
  I cu=up(S*(I(A)*L+I(a1)*v1+I(a2)*v2)*(I(6)*u*u-3*u+2),I(6)*A*u*u*u);
  cost+=I(w)*cu;
  vector<I> P(u+1);
  for(int k=0;k<=u;k++){
   int z=u-k;
   // e^(R*k/(A*L)) lower bound by outward-floored Taylor terms.
   I t=S,es=S;
   for(int n=1;n<=60;n++){t=t*k*R/(I(A)*L*n);es+=t;}
   P[0]=min(S,up(S*S,es));I sum=P[0];
   for(int j=1;j<=z;j++){
    I num=0;if(j>=v1)num+=I(a1)*v1*P[j-v1];if(j>=v2)num+=I(a2)*v2*P[j-v2];
    P[j]=min(S,up(I(k)*num,I(A)*L*j));sum+=P[j];
   }
   sum=min(S,sum);I js=0;
   if(z>=v1)js+=I(a1)*P[z-v1];if(z>=v2)js+=I(a2)*P[z-v2];
   F[k]+=I(w)*sum;J[k]+=I(w)*js;K2[k]+=I(w)*R*R*sum;
  }
 }
 assert(cin.eof()&&count>0&&weight==W);
 assert(cost*TD<=TN*S*W);
 vector<I> row(L);I maxrow=0,maxerr=0,maxcert=0;int worst=-1;
 for(int k=0;k<L;k++){row[k]=up(F[k]*L,W*(L-k));assert(row[k]*TD<=TN*S);maxrow=max(maxrow,row[k]);}
 for(int k=0;k<L-1;k++){
  // E_k=(A_k + (3/(2L)) B_k)/(4(L-k-1)) where
  // A_k=sum w r_i P_{u-k-v_i}(k/L), B_k=sum w R^2 F_{u-k}(k/L).
  I e=up(I(2)*L*A*J[k]+I(3)*K2[k],I(8)*L*(L-k-1)*W*A*A);
  maxerr=max(maxerr,e);I z=max(row[k],row[k+1])+e;
  assert(z*TD<=TN*S);if(z>maxcert){maxcert=z;worst=k;}
 }
 cout.precision(17);
 cout<<"EXACT PASS "<<count<<" strategies, "<<L<<" rows/cells; cost "<<double(cost)/double(S*W)
     <<", max row "<<double(maxrow)/double(S)<<", max interpolation error "<<double(maxerr)/double(S)
     <<", max cell ratio "<<double(maxcert)/double(S)<<" at "<<worst<<"\n";
}
