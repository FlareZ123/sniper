// Exact diagnostic for the structural no-gap and double-split theorems.
// g++ -O3 -std=c++17 no_gap_split_agent9.cpp -o check; ./check 2001 5000
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using V=vector<int>;using LL=long long;using I=__int128_t;
bool rep2(int a,int b,int n){if(n<0)return false;int g=gcd(a,b);if(n%g)return false;a/=g;b/=g;n/=g;if(a>b)swap(a,b);if(a==1)return true;if(n>=(a-1)*(LL)(b-1))return true;for(int i=0;i<a&&i*b<=n;++i)if((n-i*b)%a==0)return true;return false;}
bool rep3(int a,int b,int c,int n){if(n<0)return false;if(n%gcd(gcd(a,b),c))return false;if(c<a)swap(c,a);if(c<b)swap(c,b);for(int i=0;i*c<=n;++i)if(rep2(a,b,n-i*c))return true;return false;}
bool regular(int C,const V&w,const vector<V>&ds){for(int x:w)for(int e:ds[x]){int l=0,r=0;for(int z:w){l+=z%e==0;r+=(C-z)%e==0;}if(l>r)return false;}return true;}
bool no_pair(int C,const V&w){for(int i=0;i<int(w.size());++i)for(int j=i+1;j<int(w.size());++j){int k=0;for(int z:w)k+=rep2(w[i],w[j],C-z);if(k<2)return false;}return true;}
struct Stats{LL orientations=0,distinct=0,splitX=0,splitM=0,other=0,subsets=0,coeff=0,ids=0,deficient=0,nonprimitive=0,alternate=0;map<string,LL>types;};
vector<I> coefficients(const V& den,const V& num,int D){vector<I>f(D+1);f[0]=1;for(int w:den)for(int k=w;k<=D;++k)f[k]+=f[k-w];for(int w:num)for(int k=D;k>=w;--k)f[k]-=f[k-w];return f;}
void check(int C,int a,int b,int c,int u,int v,int T,Stats& st){
 int X=C-u,M=C-1;V w={a,b,c,v,u};V N={X,M,C-a,C-b,C-c,C-v};int bound=2*C;vector<vector<unsigned char>>S(32,vector<unsigned char>(bound+1));S[0][0]=1;
 for(int m=1;m<32;++m){int h=__builtin_ctz(m);S[m]=S[m^(1<<h)];for(int k=w[h];k<=bound;++k)S[m][k]|=S[m][k-w[h]];}
 auto nr=[&](int m,const V&num){int z=0;for(int t:num)z+=S[m][t];return z;};
 auto c2=[&](int m,const V&num,bool count=false){for(int s=m;s;s=(s-1)&m){if(count)++st.subsets;if(nr(s,num)<__builtin_popcount(s))return false;}return true;};
 auto gg=[&](int m){int g=0;for(int h=0;h<5;++h)if(m>>h&1)g=gcd(g,w[h]);return g;};
 auto deficient=[&](int m){return nr(m,N)<3;};
 for(int m=1;m<32;++m)if(__builtin_popcount(m)==3&&deficient(m)){++st.deficient;st.nonprimitive+=gg(m)>1;assert(!(m&16)&&nr(m,N)==2&&S[m][X]&&S[m][M]);}
 auto make=[&](int i,int d,int j){int G=C-w[i],H=C-w[j];V base={X,M};for(int t=0;t<4;++t)if(t!=i&&t!=j)base.push_back(C-w[t]);V N0=base,N1=base;N0.push_back(G+H-d);N1.push_back(G-d);N1.push_back(H-d);return pair<V,V>{N0,N1};};
 auto verify=[&](int i,int d,int j){auto[N0,N1]=make(i,d,j);int mask0=d==u?15:31;assert(c2(mask0,N0,true)&&c2(31,N1,true));V den={1,a,b,c,u,v},den0=den;den0.erase(find(den0.begin(),den0.end(),d));int D=accumulate(N.begin(),N.end(),0)-accumulate(den.begin(),den.end(),0);auto F=coefficients(den,N,D),F0=coefficients(den0,N0,D),F1=coefficients(den,N1,D);for(int t=0;t<=D;++t){assert(F[t]>=0&&F0[t]>=0&&F1[t]>=0);assert(F[t]==F0[t]+(t>=d?F1[t-d]:0));++st.ids;st.coeff+=3;}};
 bool solved=false;
 if(X%v==0){for(int i=0;i<3&&!solved;++i)if(X%w[i]==0){int R=15^(1<<i),K=X+C-v-w[i];if(!S[7][K]||deficient(R))continue;bool ok=true;for(int h=0;h<3;++h)if(h!=i){int m=8|(1<<i)|(1<<h);if(deficient(m)&&gg(m)>1)ok=false;}if(ok){verify(i,u,3);++st.splitX;solved=true;}}}
 else if(X%u==0&&M%v==0){for(int i=0;i<3&&!solved;++i)if(M%w[i]==0){int R=15^(1<<i),K=M+C-v-w[i];bool ok=S[7][K]&&S[R][K]&&!deficient(R);for(int h=0;h<3;++h)if(h!=i){if(X%w[h]&&X%w[i]==0)ok=false;int m=8|(1<<i)|(1<<h);if(deficient(m)&&gg(m)>1)ok=false;}if(ok){verify(i,1,3);++st.splitM;solved=true;}}}
 string tag=string(T==M?"M":"X")+(X%u==0?"X":"M")+(X%v==0?"X":"M");++st.types[tag];
 if(!solved){++st.other;bool alt=false;for(int i=0;i<4&&!alt;++i)for(int j=i+1;j<4&&!alt;++j)for(int d:{1,u}){auto[N0,N1]=make(i,d,j);if(c2(d==u?15:31,N0)&&c2(31,N1)){verify(i,d,j);++st.alternate;alt=true;break;}}cout<<"uncovered "<<C<<" "<<a<<" "<<b<<" "<<c<<" "<<u<<" "<<v<<" "<<tag<<" alternate="<<alt<<"\n";}
}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2001,N=argc>2?atoi(argv[2]):5000;assert(5<=lo&&lo<=N&&N<=20000);vector<V>ds(N+1);for(int i=1;i<=N;++i)for(int j=i;j<=N;j+=i)ds[j].push_back(i);set<array<int,6>>cases;Stats st;
 for(int C=lo;C<=N;++C){int M=C-1;V us=ds[C];us.insert(us.end(),ds[M].begin(),ds[M].end());sort(us.begin(),us.end());us.erase(unique(us.begin(),us.end()),us.end());for(int u:us)if(u>1&&2*u<C){int X=C-u;for(int typ=0;typ<2;++typ){int T=typ?M:X,U=typ?X:M;for(int a:ds[T])if(a>1&&2*a<C&&(C-a)%u)for(int b:ds[T])if(b>=a&&2*b<C&&(C-b)%u&&rep2(a,b,U))for(int c:ds[U])if(c>1&&2*c<C&&(C-c)%u&&rep2(a,c,T)&&rep2(b,c,T)&&rep2(a,c,U)&&rep2(b,c,U)&&!rep3(a,b,c,C)&&!rep3(a,b,c,C-a)&&!rep3(a,b,c,C-b)&&!rep3(a,b,c,C-c)){V vs=ds[X];vs.insert(vs.end(),ds[M].begin(),ds[M].end());sort(vs.begin(),vs.end());vs.erase(unique(vs.begin(),vs.end()),vs.end());for(int v:vs)if(v>1&&2*v<C){int Y=C-v;if(Y%u==0||Y%v==0||(C-a)%v==0||(C-b)%v==0||(C-c)%v==0||rep3(a,b,c,Y))continue;V w={1,a,b,c,u,v};if(!regular(C,w,ds)||!no_pair(C,w))continue;++st.orientations;array<int,3>t={a,b,c};sort(t.begin(),t.end());if(!cases.insert({C,t[0],t[1],t[2],u,v}).second)continue;++st.distinct;check(C,a,b,c,u,v,T,st);}}}}}
 cout<<"C="<<lo<<".."<<N<<" orientations="<<st.orientations<<" canonical="<<st.distinct<<" X-split="<<st.splitX<<" M-split="<<st.splitM<<" remaining="<<st.other<<" finite-alternate="<<st.alternate<<"\n";for(auto[k,n]:st.types)cout<<k<<" "<<n<<"\n";cout<<"deficient triples="<<st.deficient<<" nonprimitive="<<st.nonprimitive<<" subset checks="<<st.subsets<<" coefficients="<<st.coeff<<" identity coefficients="<<st.ids<<" PASS\n";
}
