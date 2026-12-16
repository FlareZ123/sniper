// Restricted search for a rank-four vector matroid realized as a PSD dual.
// An ambient hyperplane H intersected with the selected points is tested
// with one extra white point x: x must be forceable. A failing test only
// rules out equality to the intended vector matroid, not every possible
// PSD matroid on the same graph.
// Usage: executable PRIME [FIRST_DIAGONAL_FORM [END_DIAGONAL_FORM]]
// Supported exact runs: PRIME=2,3,5. Coefficients of nonzero coordinates
// are restricted to +1,-1.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <bit>
#include <cstdint>
using namespace std;
using U=uint32_t;using V=array<int,4>;
int p;
int dot(V a,V b,V w){int s=0;for(int i=0;i<4;i++)s+=a[i]*b[i]*w[i];return ((s%p)+p)%p;}
vector<V> vecs;vector<U> g,hs;vector<int> ats;
int bc(U a){return __builtin_popcount(a);}int low(U a){return __builtin_ctz(a);}
U component(U W,U x){U C=x,T=x;while(T){int i=low(T);T&=T-1;U b=g[i]&W&~C;C|=b;T|=b;}return C;}
bool forces(U P,U W,U x){while(W&x){U F=0;U A=W;while(A){U C=component(A,A&-A);A^=C;U B=P&~W;while(B){int i=low(B);B&=B-1;U b=g[i]&C;if(b&&!(b&(b-1)))F|=b;}}if(!F)return false;W&=~F;}return true;}
bool check(U P){for(U h:hs){U H=h&P;U X=P&~H;while(X){U x=X&-X;X^=x;if(!forces(P,H|x,x))return false;}}return true;}
int vrank(U W){vector<V> a;while(W){int i=low(W);W&=W-1;a.push_back(vecs[i]);}int r=0;for(int j=0;j<4;j++){int k=r;while(k<(int)a.size()&&!(a[k][j]%p))k++;if(k==(int)a.size())continue;swap(a[r],a[k]);for(k=r+1;k<(int)a.size();k++){int x=a[k][j],y=a[r][j];for(int l=j;l<4;l++)a[k][l]=(a[k][l]*y-a[r][l]*x+p*p*4)%p;}r++;}return r;}
bool circuits(U P){for(U C=P;C;C=(C-1)&P){int k=bc(C);if(k>5||k<2||vrank(C)!=k-1)continue;bool circ=true;for(U S=C;S;S&=S-1){U x=S&-S;if(vrank(C^x)!=k-1){circ=false;break;}}if(circ&&component(C,C&-C)!=C)return false;}return true;}
int main(int argc,char**argv){p=atoi(argv[1]);int wstart=argc>2?atoi(argv[2]):0,wend=argc>3?atoi(argv[3]):(p-1)*(p-1)*(p-1);
 for(int i=1;i<=3;i++){V v={};v[i]=1;vecs.push_back(v);ats.push_back(1<<(i-1));}
 vector<int> coeff={1};if(p>2)coeff.push_back(p-1);
 for(int i=1;i<=3;i++)for(int s:coeff){V v={1,0,0,0};v[i]=s;vecs.push_back(v);ats.push_back(1<<(i-1));}
 for(int i=1;i<=3;i++)for(int j=i+1;j<=3;j++)for(int s:coeff)for(int t:coeff){V v={1,0,0,0};v[i]=s;v[j]=t;vecs.push_back(v);ats.push_back((1<<(i-1))|(1<<(j-1)));}
 int n=vecs.size();V ones={1,1,1,1};for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){V v={a,b,c,d};if(v==V{}||*find_if(v.begin(),v.end(),[](int a){return a!=0;})!=1)continue;U H=0;for(int i=0;i<n;i++)if(!dot(v,vecs[i],ones))H|=1u<<i;hs.push_back(H);}sort(hs.begin(),hs.end(),[](U a,U b){return bc(a)>bc(b)||(bc(a)==bc(b)&&a<b);});hs.erase(unique(hs.begin(),hs.end()),hs.end());
 cerr<<"p "<<p<<" n "<<n<<" hs "<<hs.size()<<endl;unsigned long long nt=0,passed=0,valid=0;
 for(int widx=wstart;widx<wend;widx++){int wtmp=widx;V weights={1,1,1,1};for(int i=1;i<=3;i++){weights[i]=1+wtmp%(p-1);wtmp/=p-1;}
 g.assign(n,0);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&dot(vecs[i],vecs[j],weights))g[i]|=1u<<j;
 long long tested=0,pass=0,ok=0;for(U M=1;M<(1u<<(n-3));M++){U P=7|(M<<3);int ts=0;for(U S=P&~7u;S;S&=S-1)ts|=1<<ats[low(S)];
  if(bc(ts&((1<<3)|(1<<5)|(1<<6)))<2)continue;
  bool good=true;for(int s=1;s<7;s++)if(ts>>s&1){bool has=false;for(int t=1;t<7;t++)if((ts>>t&1)&&!(s&t))has=true;if(!has){good=false;break;}}if(!good)continue;
  tested++;if(!check(P))continue;pass++;if(!circuits(P))continue;ok++;bool adjacent=false;for(U S=P&~7u;S;S&=S-1){int i=low(S);for(U T=(S&(S-1))&g[i];T;T&=T-1){int j=low(T);if((ats[i]|ats[j])==7&&(ats[i]&ats[j]))adjacent=true;}}
  cout<<"VALID weights "<<weights[1]<<weights[2]<<weights[3]<<" mask "<<P<<" types "<<ts<<" crossing-adjacent "<<adjacent<<" n "<<bc(P)<<endl;
  if(adjacent){for(U S=P;S;S&=S-1){auto v=vecs[low(S)];cout<<v[0]<<","<<v[1]<<","<<v[2]<<","<<v[3]<<" ";}cout<<endl;return 0;}
 }
 cerr<<"weights "<<weights[1]<<weights[2]<<weights[3]<<" tested "<<tested<<" hyperplane pass "<<pass<<" all valid "<<ok<<endl;nt+=tested;passed+=pass;valid+=ok;
 }
 cout<<"TOTAL "<<nt<<" "<<passed<<" "<<valid<<endl;
}
