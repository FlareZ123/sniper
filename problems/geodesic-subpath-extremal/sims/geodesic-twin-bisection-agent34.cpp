// Exact retained-twin feedback with integer bisection; see Agent34 proof.
// Compile: g++ -O3 -std=c++17 geodesic-twin-bisection-agent34.cpp -o check
// Run ./check (assertions enabled). All computed values fit signed __int128 for n<=64.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <array>
#include <string>

using namespace std;
using I=__int128_t;
using W=vector<int>;
using Pair=pair<I,I>;
using Mask=vector<vector<vector<bool>>>;
string str(I x){if(x==0)return "0";string s;bool neg=x<0;if(neg)x=-x;while(x){s.push_back('0'+int(x%10));x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
I c2(I x){return x*(x-1)/2;}
I score(const W&w){I t=0;for(int i=0;i<(int)w.size();i++){I p=1;for(int j=i;j<(int)w.size();j++)t+=(p*=w[j]);if(i+1<(int)w.size())t+=I(w[i])*w[i+1]*(w[i]+w[i+1]-2)/2;}return t;}
W canon(int n){int r=n%3,k=(n-array<int,3>{6,10,8}[r])/3;W w={1,2};if(r==1)w.push_back(2);for(int i=0;i<k;i++)w.push_back(3);w.push_back(2);if(r!=0)w.push_back(2);w.push_back(1);return w;}
I pref(const W&w,int j){I z=1;for(int i=(int)w.size()-1;i>=j;i--)z=1+w[i]*z;return z;}
struct Tables{vector<I> F,G,P,U,H;vector<W> w;vector<vector<I>> A,B;Tables(int N):F(N+1),G(N+1),P(N+1),U(N+1),H(N+1),w(N+1),A(N+1),B(N+1){F[0]=1;vector<int> cnt(N+1);cnt[0]=1;for(int m=1;m<=N;m++){I f=0,g=0;int a0=0,c=0;for(int a=1;a<=m;a++){I x=1+a*F[m-a];if(x>f){g=f;f=x;a0=a;c=cnt[m-a];}else if(x==f)c+=cnt[m-a];else g=max(g,x);if(G[m-a]){I y=1+a*G[m-a];if(y<f)g=max(g,y);}}F[m]=f;G[m]=g;cnt[m]=c;w[m]={a0};w[m].insert(w[m].end(),w[m-a0].begin(),w[m-a0].end());assert(pref(w[m],0)==f&&f>F[m-1]);if(m>=5){assert(cnt[m]==1&&*max_element(w[m].begin(),w[m].end())<=3&&w[m].back()==1);for(int i=0;i<(int)w[m].size();i++)if(w[m][i]>=2)assert((i?w[m][i-1]:0)+(i+1<(int)w[m].size()?w[m][i+1]:0)>=2);}}
for(int m=0;m<=N;m++){for(int s=0;s<=m;s++)P[m]=max(P[m],F[s]*F[m-s]);if(m){I v=0;for(int d=0;d<m;d++)v=max(v,1+d*F[m-1-d]+c2(d)*P[m-1-d]);U[m]=U[m-1]+v;}H[m]=score(w[m]);A[m].resize(m+1);B[m].resize(m+1);I lost=I(1)<<120;if(m>=5){I p=1;for(int i=0;i+1<(int)w[m].size();i++){lost=min(lost,p*pref(w[m],i+2));p*=w[m][i];}}for(int a=1;a<=m;a++){A[m][a]=a*F[m-a];B[m][a]=A[m][a];if(m>=5&&a==w[m][0])B[m][a]=max(a*G[m-a],A[m][a]-lost);}}}
};
I side(const Tables&T,const vector<I>&M,int m,int a,int l,int b,I x,bool ideal){if(ideal)return T.H[m]+b*c2(a);I e=c2(a)*T.P[m-a];I E=M[m]+b*e;for(int q=1;q<=min(b,l-1);q++)E=min(E,M[m+q]-q*(1+x)-a*c2(q)+(b-q)*e);return E;}
Mask masks(int n,const Tables&T,const vector<I>&M,I L){auto c=canon(n),r=c;reverse(r.begin(),r.end());Mask z(n+1);for(int s=0;s<=n;s++){z[s].resize(s+1);for(int a=0;a<=s;a++)z[s][a].resize(n-s+1);}for(int s=5;s<=n-5;s++){int t=n-s;auto w=T.w[s];reverse(w.begin(),w.end());w.insert(w.end(),T.w[t].begin(),T.w[t].end());assert(score(w)<L||(score(w)==L&&(w==c||w==r)));for(int a=1;a<=s;a++)for(int b=1;b<=t;b++){I x=T.A[s][a],y=T.A[t][b],u=T.B[s][a],v=T.B[t][b];I ex=side(T,M,s,a,t,b,u,false),ey=side(T,M,t,b,s,a,v,false);if(u*v+ex+ey>=L)continue;if(a==T.w[s][0]&&x*v+side(T,M,s,a,t,b,x,true)+ey>=L)continue;if(b==T.w[t][0]&&u*y+ex+side(T,M,t,b,s,a,y,true)>=L)continue;z[s][a][b]=true;}}return z;}
I rootbound(int n,const Mask&z,const Mask* rr=nullptr,const Mask* cc=nullptr){vector<vector<vector<Pair>>>D(n+1);vector<vector<I>>full(n+1),sums(n+1);for(int s=n;s>=1;s--){D[s].resize(s+1);full[s].resize(s+1);sums[s].resize(s+1);for(int a=1;a<=s;a++){auto &out=D[s][a];if(s==n){out={{1,0}};}else{vector<Pair> cand;I best0=-1;for(int b=1;b<=n-s;b++){auto &nxt=D[s+b][b];if(nxt.empty())continue;bool rows=(rr&&(*rr)[s][a][b]),cols=(cc&&(*cc)[s][a][b]);if(rows||cols){if(a==1||(cols&&b==1))continue;if(rows&&cols){for(auto [c,d]:nxt)cand.emplace_back(1+(b-1)*c,(b-1)*d);}else if(cols)best0=max(best0,1+(b-1)*sums[s+b][b]);else cand.emplace_back(1,full[s+b][b]);}else if(z[s][a][b]){if(a==1)continue;for(auto [c,d]:nxt)cand.emplace_back(1+(b-1)*(c+d),c);}else best0=max(best0,1+full[s+b][b]);}if(best0>=0)cand.emplace_back(best0,0);sort(cand.begin(),cand.end(),[](auto x,auto y){return x.first!=y.first?x.first>y.first:x.second>y.second;});I best=-1;for(auto [c,d]:cand)if(c+d>best){out.emplace_back(c,d);best=c+d;}}
for(auto[c,d]:out){full[s][a]=max(full[s][a],a*c+(a-1)*d);sums[s][a]=max(sums[s][a],c+d);}}}I ans=0;for(auto[c,d]:D[1][1])ans=max(ans,c);return ans;}
// Directional feedback from the Director's theorem, with endpoint subtraction.
pair<Mask,Mask> forbidden(int n,const Tables&T,const vector<I>&M,I L,I d){Mask r(n+1),c(n+1);for(int s=0;s<=n;s++){r[s].resize(s+1);c[s].resize(s+1);for(int a=0;a<=s;a++){r[s][a].resize(n-s+1);c[s][a].resize(n-s+1);}}for(int s=1;s<n;s++){int t=n-s;for(int a=1;a<=s;a++)for(int b=1;b<=t;b++){I ex=min(M[s+b]-s-b,M[s]+b*c2(a)*T.P[s-a]),ey=min(M[t+a]-t-a,M[t]+a*c2(b)*T.P[t-b]);if(s*d-c2(s)+ey<L)c[s][a][b]=true;if(t*d-c2(t)+ex<L)r[s][a][b]=true;}}return {r,c};}
// All values below are author-level universal upper bounds from the Director's exact certificate.
vector<I> initial(const Tables&T,int N){vector<I>M=T.U;long long small[]={0,1,3,6,12,20,33,49,74,105,151,209,303,421,605,1866,2658,4171,6083,8525,12305,16719,24160,32764,46955,67032,92884,132539,186277,260278,369395,520837,730607,1030313,1449279,2041965,2876095,4035011,5639875,8091902,11323634,15798672,22346037,32330474,45042550,63179312,89962595,126051433,179409450,253019326,360002397,507843977,714779114,1007401165,1445401564,2087407526,2967748853,4219009425,5920646288,8576521372,12305443591,17420362581,24994433153,35509993784,51748723574};for(int i=15;i<=min(N,64);i++)M[i]=small[i];return M;}
bool fast(int n,const Tables&T,const vector<I>&M,I K){auto z=masks(n,T,M,K);I d=rootbound(n,z);while(n*d>=2*K-n){auto f=forbidden(n,T,M,K,d);I d1=rootbound(n,z,&f.first,&f.second);if(d1>=d)return false;d=d1;}return true;}
int main(){Tables T(64);auto M=initial(T,64);for(int n=15;n<=59;n++){I L=score(canon(n));I old=M[n],dd=0;for(int d=0;d<n;d++)dd=max(dd,1+d*T.F[n-1-d]+c2(d)*T.P[n-1-d]);M[n]=min(M[n],M[n-1]+dd);bool yes=fast(n,T,M,L);if(yes)M[n]=L;else{I lo=L,hi=M[n]+1;while(hi-lo>1){I mid=(lo+hi)/2;if(fast(n,T,M,mid)){hi=mid;M[n]=min(M[n],mid-1);}else lo=mid;}}cout<<n<<" L="<<str(L)<<" U="<<str(M[n])<<" old="<<str(old)<<" "<<(yes?"PASS":"OPEN")<<"\n"<<flush;if(n==55||n>=57)assert(yes);}}
