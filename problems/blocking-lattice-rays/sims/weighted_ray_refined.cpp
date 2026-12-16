#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <iomanip>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using I=int64_t;using B=__int128_t;
const int K=5, Q=1000;
#ifdef DIRECTED
const int w[6][6]={{206,201,220,250,344,303},{201,210,235,249,317,322},{220,235,258,244,286,295},{250,249,244,241,265,210},{344,317,286,265,222,66},{303,322,295,210,66,0}};
const int L=1560, MAXW=344, CUTOFF=3, MINLEN=3, DEFAULTN=5040;
#else
const int w[6][6]={{438,473,563,670,923,652},{473,516,616,724,923,652},{563,616,692,785,849,574},{670,724,785,839,700,412},{923,923,849,700,500,194},{652,652,574,412,194,0}};
const int L=3060, MAXW=1000, CUTOFF=2, MINLEN=2, DEFAULTN=2520;
#endif
int N,D,H;vector<int> W;
inline I exactW(int x,int y,int den){
 int u=K*abs(2*x-den), v=K*abs(2*y-den);
 int i=min(u/den,K-1),j=min(v/den,K-1);int f=u-i*den,g=v-j*den;
 assert(f>=0&&f<=den&&g>=0&&g<=den);
 if(f>=g)return I(den-f)*w[i][j]+I(f-g)*w[i+1][j]+I(g)*w[i+1][j+1];
 return I(den-g)*w[i][j]+I(g-f)*w[i][j+1]+I(f)*w[i+1][j+1];
}
inline int wt(int x,int y){return W[size_t(abs(x-H))*(H+1)+abs(y-H)];}
inline void sortuniq(vector<int>&a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());}
// All changes of weight's affine formula are on x,y,s=x+y,t=x-y
// lines at multiples of D/(2K). Include all such full lines.
I cap(int A,int Bv,int k){
 int X=D-k*A,Y=D-k*Bv,G=D/(2*K);assert(X>=0&&Y>=0);
 vector<int>x={0,X},y={0,Y},s,t;
 auto lines=[&](vector<int>&v,int shift,int lo,int hi){int l=lo+shift,r=hi+shift;int q=l/G;if(q*G<l)q++;for(int qg=q*G;qg<=r;qg+=G){if(qg-shift>=lo)v.push_back(qg-shift);}};
 for(int i=0;i<=k;i++){
  lines(x,i*A,0,X);lines(y,i*Bv,0,Y);lines(s,i*(A+Bv),0,X+Y);lines(t,i*(A-Bv),-Y,X);
 }
 sortuniq(x);sortuniq(y);sortuniq(s);sortuniq(t);
 I ans=0;
 auto chk=[&](int a,int b){if(a<0||a>X||b<0||b>Y)return;I val=wt(a,b)+wt(a+k*A,b+k*Bv);for(int i=1;i<k;i++)val+=2*I(wt(a+i*A,b+i*Bv));ans=max(ans,val);};
 for(int a:x){for(int b:y)chk(a,b);for(int c:s)chk(a,c-a);for(int c:t)chk(a,a-c);}
 for(int b:y){for(int c:s)chk(c-b,b);for(int c:t)chk(c+b,b);}
 for(int c:s)for(int e:t){assert((c+e)%2==0);chk((c+e)/2,(c-e)/2);}
 return ans;
}
string show(B x){if(!x)return"0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
void large(int argc,char**argv){
 N=argc>2?atoi(argv[2]):DEFAULTN;D=4*N;H=D/2;assert(N>=20&&N<=10080&&N%20==0);assert(D%20==0);
 int start=argc>3?atoi(argv[3]):N/20,end=argc>4?atoi(argv[4]):N/CUTOFF;assert(start>=N/20&&end<=N/CUTOFF&&start<end);
 W.resize(size_t(H+1)*(H+1));
 #pragma omp parallel for schedule(static)
 for(int x=0;x<=H;x++)for(int y=0;y<=H;y++)W[size_t(x)*(H+1)+y]=exactW(H+x,H+y,D);
 for(int i=0;i<=K;i++)for(int j=0;j<=K;j++){if(i<K)assert(2*K*abs(w[i+1][j]-w[i][j])<=L);if(j<K)assert(2*K*abs(w[i][j+1]-w[i][j])<=L);}
 const I den=2LL*Q*D;
 vector<I> row(N/CUTOFF);
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=start;i<end;i++){
  I r=0;int A=4*i+2,k=D/A,k0=(N-1)/i;assert(k0>=k);
  for(int j=0;j<=i;j++){
   int Bv=4*j+2;I mx=0;
   for(int ell=k;ell>=MINLEN;ell--){if(mx>=I(ell)*MAXW*den/Q)break;mx=max(mx,cap(A,Bv,ell));}
   I extra=0;
   for(int ell=k+1;ell<=k0;ell++){I other=cap(4*i,4*j,ell);extra=max(extra,other-den+I(8)*L*ell*ell);}
   // Integrate a convex Lipschitz envelope via its endpoint chord.
   I twiceUpper=max(extra,mx-den)+max(extra,mx-den+I(4)*L*k*k);
   int mult=(j==i?1:2);r+=mult*twiceUpper;
  }
  row[i]=r;
 }
 B sum=0;for(int i=start;i<end;i++)sum+=row[i];
 B integralDen=B(den)*4*N*N;
 cout<<show(sum)<<" "<<show(integralDen)<<"\n";
}
void tail(int M){
 assert(M>=1&&M<=2000);int den=4*M*M; const int X=M/8;assert(M%8==0);
 vector<I> best(M);
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<M;i++){
  int t=2*i+1;I mx=0;
  for(int j=0;j<=M;j++){
   I sum=0;
   for(int l=0;l<X;l++){
    int x=(2*l+1)*16*M;
    int y=2*M*j+t*(8*(2*l+1)-2*M+j);y=max(0,min(den,y));
    sum+=exactW(x,y,den);
   }
   mx=max(mx,sum);
  }
  best[i]=mx;
 }
 B sum=0;for(I x:best)sum+=x;
 B divisor=B(M)*X*Q*den;
 cout<<show(sum)<<" "<<show(divisor)<<"\n";
}
int main(int argc,char**argv){
 assert(argc>=2);string mode=argv[1];
 if(mode=="large")large(argc,argv);
 else if(mode=="tail")tail(argc>2?atoi(argv[2]):1600);
 else return 1;
}
