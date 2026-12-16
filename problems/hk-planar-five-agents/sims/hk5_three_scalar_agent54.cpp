#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <cstdlib>
#include <chrono>
#include <fstream>
#include <string>
using namespace std;
using I=int64_t;using W=__int128_t;
struct Mat {I a[3][4]{};};
struct Mode {array<int,3> m; Mat a; int reflect;};
vector<Mode> modes;
W det(I a,I b,I c,I d,I e,I f,I g,I h,I i){return (W)a*((W)e*i-(W)f*h)-(W)b*((W)d*i-(W)f*g)+(W)c*((W)d*h-(W)e*g);}
W ab(W x){return x<0?-x:x;}
string str(W x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
vector<vector<int>> adj;vector<vector<bool>> edge;
Mat mul(const Mat&a,const Mat&b,I den){Mat c;for(int i=0;i<3;i++){for(int j=0;j<3;j++)for(int k=0;k<3;k++)c.a[i][j]+=a.a[i][k]*b.a[k][j];c.a[i][3]=a.a[i][3]*den;for(int k=0;k<3;k++)c.a[i][3]+=a.a[i][k]*b.a[k][3];}return c;}
void generate(){for(int a=0;a<32;a++)for(int b=0;b<32;b++)for(int c=0;c<32;c++) {array<int,3> m={a,b,c};if(!(a&1)||!(b&2)||!(c&4))continue;bool ok=1;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if((m[i]>>j&1)&&!(m[j]>>i&1))ok=0;if(!ok)continue;array<int,3> p={0,1,2};bool contiguous=false;do{int order[5]={3,p[0],p[1],p[2],4};bool all=true;for(int i=0;i<3;i++){int first=5,last=-1;for(int j=0;j<5;j++)if(m[i]>>order[j]&1){first=min(first,j);last=max(last,j);}if(last-first+1!=__builtin_popcount(m[i]))all=false;}if(all){contiguous=true;break;}}while(next_permutation(p.begin(),p.end()));if(!contiguous)continue;Mode M{};M.m=m;for(int i=0;i<3;i++){I s=60/__builtin_popcount(m[i]);for(int j=0;j<3;j++)M.a.a[i][j]=(m[i]>>j&1)*s;M.a.a[i][3]=(m[i]>>4&1)*s;}modes.push_back(M);}
 for(auto&M:modes){auto r=M.m;for(auto& x:r)x=(x&7)|((x&8)<<1)|((x&16)>>1);auto it=lower_bound(modes.begin(),modes.end(),r,[](const Mode&a,const array<int,3>&b){return a.m<b;});assert(it!=modes.end()&&it->m==r);M.reflect=it-modes.begin();}}
I nword=0,nsing=0,nstat=0,nrej=0,npass=0,npre=0;
bool canonical(const vector<int>& w){int q=w.size();for(int k=0;k<q;k++)for(int r=0;r<2;r++){for(int i=0;i<q;i++){int a=w[(i+k)%q];if(r)a=modes[a].reflect;if(a<w[i])return false;if(a>w[i])break;}}return true;}
void check(const vector<int>&w,const Mat&P,I D){nword++;I a=D-P.a[0][0],b=-P.a[0][1],c=-P.a[0][2],d=-P.a[1][0],e=D-P.a[1][1],f=-P.a[1][2],g=-P.a[2][0],h=-P.a[2][1],i=D-P.a[2][2];W den=det(a,b,c,d,e,f,g,h,i);if(!den){nsing++;return;}assert(den>0);I x0=P.a[0][3],x1=P.a[1][3],x2=P.a[2][3];array<W,3>x={det(x0,b,c,x1,e,f,x2,h,i),det(a,x0,c,d,x1,f,g,x2,i),det(a,b,x0,d,e,x1,g,h,x2)};auto initial=x;for(W z:x)assert(z>=0&&z<=den);array<W,3>L{},U={den+1,den+1,den+1};int change=0;
 for(int j:w){auto&M=modes[j];W z[5]={x[0],x[1],x[2],0,den};array<W,3> y{};for(int k=0;k<3;k++){W s=0;for(int l=0;l<5;l++){W dist=ab(z[k]-z[l]);if(M.m[k]>>l&1){L[k]=max(L[k],dist);s+=z[l];}else U[k]=min(U[k],dist);}if(L[k]>=U[k]){nrej++;return;}assert(s%__builtin_popcount(M.m[k])==0);y[k]=s/__builtin_popcount(M.m[k]);if(y[k]!=x[k])change|=1<<k;}if(L[0]>=U[1]||max(L[0],L[1])>=U[2]){nrej++;return;}x=y;}
 assert(x==initial);if(change!=7){nstat++;return;}npass++;printf("FOUND q%zu den=%s x=%s,%s,%s word",w.size(),str(den).c_str(),str(x[0]).c_str(),str(x[1]).c_str(),str(x[2]).c_str());for(int j:w)printf(" %d/%d/%d",modes[j].m[0],modes[j].m[1],modes[j].m[2]);printf("\n");fflush(stdout);}
void run(int q,int lo,int hi){nword=nsing=nstat=nrej=npass=npre=0;vector<int>w;auto rec=[&](auto&&self,Mat P,I D)->void{if((int)w.size()==q){if(!edge[w.back()][w[0]]||!canonical(w))return;for(int i=0;i<3;i++){int n=0;for(int j:w)n+=modes[j].m[i]!=(1<<i);if(n<2){npre++;return;}}check(w,P,D);return;}int a=w.empty()?lo:w[0],b=w.empty()?hi:(int)modes.size();auto use=[&](int j){if(j<a||j>=b)return;if(w.empty()&&j>modes[j].reflect)return;if(!w.empty()&&modes[j].reflect<w[0])return;if((int)w.size()==q-1&&!edge[j][w[0]])return;w.push_back(j);self(self,mul(modes[j].a,P,D),D*60);w.pop_back();};if(w.empty()){for(int j=a;j<b;j++)use(j);}else for(int j:adj[w.back()])use(j);};Mat Id;for(int i=0;i<3;i++)Id.a[i][i]=1;rec(rec,Id,1);printf("q=%d range=%d,%d modes=%zu pre=%lld checked=%lld singular=%lld stationary=%lld rejected=%lld feasible=%lld\n",q,lo,hi,modes.size(),(long long)npre,(long long)nword,(long long)nsing,(long long)nstat,(long long)nrej,(long long)npass);fflush(stdout);}
int main(int argc,char**argv){generate();printf("modes=%zu\n",modes.size());int q=argc>1?atoi(argv[1]):2;assert(q>=2&&q<=7);adj.resize(modes.size());edge.assign(modes.size(),vector<bool>(modes.size()));ifstream f("hk5_transitions_three.txt");int a,b;int n=0;while(f>>a>>b){adj[a].push_back(b);edge[a][b]=true;n++;}assert(n==7868);run(q,argc>2?atoi(argv[2]):0,argc>3?atoi(argv[3]):modes.size());}
