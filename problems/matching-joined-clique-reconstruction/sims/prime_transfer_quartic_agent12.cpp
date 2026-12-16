// Full prime transfer quartic, n=10+z. Exact coverage; spectral necessary filters.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=uint32_t; using I=uint64_t;
const int M=30; int z,m,n,ad[M],rem[M],d[M],dd[M]; int x[5][M]; long long port=0,port2=0,leaf=0,mom3=0,tri=0,allmom=0,sigpass=0,iso=0; bool found=false; int viarg=-1,wiarg=-1,karg=100,kdiff;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);} void edge(int a,int b,bool t){if(t){ad[a]|=1u<<b;ad[b]|=1u<<a;}else{ad[a]&=~(1u<<b);ad[b]&=~(1u<<a);}}
vector<int> reps(int k){int mm=k*(k-1)/2,ix[5][5]={},j=0;for(int a=0;a<k;a++)for(int b=a+1;b<k;b++)ix[a][b]=ix[b][a]=j++;vector<bool>s(1<<mm);vector<int>out;for(int a=0;a<(1<<mm);a++)if(!s[a]){out.push_back(a);vector<int>p(k);iota(p.begin(),p.end(),0);do{int b=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(a>>ix[i][j]&1)b|=1<<ix[p[i]][p[j]];s[b]=1;}while(next_permutation(p.begin(),p.end()));}return out;}
using Sig=vector<int>; vector<Sig> signatures(const vector<U>& A){vector<Sig>S(n);for(int i=0;i<n;i++){int tr=0;int h[5]={},eh[5]={};for(int j=0;j<n;j++)if(j!=i){int c=pc(A[i]&A[j]);h[c]++;if(A[i]>>j&1){tr+=c;eh[c]++;}}S[i].push_back(tr);for(auto a:h)S[i].push_back(a);for(auto a:eh)S[i].push_back(a);U seen=1u<<i,cur=seen;while(cur){U nxt=0;for(U b=cur;b;b&=b-1)nxt|=A[ct(b)];nxt&=~seen;S[i].push_back(pc(nxt));seen|=nxt;cur=nxt;}}return S;}
bool isom(const vector<U>&A,const vector<U>&B,const vector<Sig>&sa,const vector<Sig>&sb){vector<U>opts(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(sa[i]==sb[j])opts[i]|=1u<<j;vector<int>map(n,-1);function<bool(U,U)>dfs=[&](U todo,U avail){if(!todo)return true;int a=-1,best=100;U cand=0;for(U t=todo;t;t&=t-1){int i=ct(t);U c=opts[i]&avail;for(int k=0;k<n;k++)if(map[k]>=0){if(A[i]>>k&1)c&=B[map[k]];else c&=~B[map[k]];}int d=pc(c);if(!d)return false;if(d<best){best=d;a=i;cand=c;if(d==1)break;}}for(U c=cand;c;c&=c-1){int b=ct(c);map[a]=b;if(dfs(todo^(1u<<a),avail^(1u<<b)))return true;map[a]=-1;}return false;};return dfs((1u<<n)-1,(1u<<n)-1);}
// b_v=d-2 e_v; x[v]=A_B b_v. With C the common compression,
// b_v^T C^3 b_v=x[v]^T A_B x[v]. Difference can be maintained as Z edges are chosen.
int coef[M][M][4],cur[4];
vector<array<int,8>> portperm; unsigned before[8], rowmask[8];
// Lex-max representative under the exact automorphism group of the two induced port graphs.
unsigned crosscode(const array<int,8>&g){unsigned k=0;for(int a=0;a<5;a++)for(int b=5;b<8;b++)k=(k<<1)|bool(ad[g[a]]>>g[b]&1);return k;}
bool canonical_port(){array<int,8>id; iota(id.begin(),id.end(),0);unsigned base=crosscode(id);fill(before,before+8,0);for(auto &g:portperm){unsigned k=crosscode(g);if(k>base)return false;if(k==base){int i=0;while(i<8&&g[i]==i)i++;if(i<8)before[g[i]]|=1u<<i;}}return true;}
void prep_perms(){portperm.clear();array<int,5>v;array<int,3>w;iota(v.begin(),v.end(),0);do{bool ok=true;for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)if(bool(ad[a]>>b&1)!=bool(ad[v[a]]>>v[b]&1))ok=false;if(!ok)continue;iota(w.begin(),w.end(),5);do{ok=true;for(int a=0;a<3;a++)for(int b=a+1;b<3;b++)if(bool(ad[5+a]>>(5+b)&1)!=bool(ad[w[a]]>>w[b]&1))ok=false;if(!ok)continue;array<int,8>g;copy(v.begin(),v.end(),g.begin());copy(w.begin(),w.end(),g.begin()+5);portperm.push_back(g);}while(next_permutation(w.begin(),w.end()));}while(next_permutation(v.begin(),v.end()));}

bool allmoments(){// Mod 2^64 is safe as rejection only. 2C in nonorthonormal coordinates (h,q).
 I ref[M]={}; for(int v=0;v<5;v++){I q[M]={},t[M]={},h=0;for(int i=0;i<8;i++)q[i]=(i<5?1:-1)-(i==v?2:0);for(int k=0;k<n;k++){I s=0;for(int i=0;i<8;i++)s+=q[i]*I((i<5?1:-1)-(i==v?2:0));if(v==0)ref[k]=s;else if(s!=ref[k])return false;I hh=0;for(int i=0;i<8;i++)hh+=q[i];for(int i=0;i<m;i++){I v2=0;for(U a=ad[i];a;a&=a-1)v2+=q[ct(a)];t[i]=2*(v2+(i<8?h:0));}h=hh;copy(t,t+m,q);}}
 return true;
}
void test(){leaf++;for(int i=0;i<4;i++)if(cur[i])return;mom3++;
 int T[8];for(int i=0;i<8;i++){T[i]=0;for(U b=ad[i];b;b&=b-1)T[i]+=pc(ad[i]&ad[ct(b)]);T[i]/=2;T[i]+=i<5?pc(ad[i]&31u):pc(ad[i]&224u);}
 int eV=0,eW=0;for(int i=0;i<5;i++)eV+=pc(ad[i]&31u);for(int i=5;i<8;i++)eW+=pc(ad[i]&224u);eV/=2;eW/=2;
 int hist0[7]={};for(int v=0;v<5;v++){int hist[7]={};hist[eV-pc(ad[v]&31u)]++;hist[eW+pc(ad[v]&224u)]++;for(int i=0;i<8;i++){int t=T[i];if(i==v)t-=kdiff;else if(i<5)t-=bool(ad[v]>>i&1);else t+=bool(ad[v]>>i&1);assert(t>=0&&t<=6);hist[t]++;}if(v==0)copy(hist,hist+7,hist0);else if(!equal(hist,hist+7,hist0))return;}
 tri++;if(!allmoments())return;allmom++;
 vector<vector<U>>R;vector<vector<Sig>>SS;vector<Sig>ref;for(int v=0;v<5;v++){vector<U>A(n);for(int i=0;i<m;i++){A[i]=ad[i];int root=i==v||i>=5&&i<8?m+1:m;if(i<8){A[i]|=1u<<root;A[root]|=1u<<i;}}auto S=signatures(A),T=S;sort(T.begin(),T.end());if(v==0)ref=T;else if(T!=ref)return;R.push_back(A);SS.push_back(S);}sigpass++;for(int i=1;i<5;i++)if(!isom(R[0],R[i],SS[0],SS[i]))return;iso++;found=true;cout<<"FOUND n="<<n<<"\n";for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(ad[i]>>j&1)cout<<i<<","<<j<<" ";cout<<"\n";
}
void zin(int a){if(found)return;while(a<m&&rem[a]==0)a++;if(a==m){test();return;}if(rem[a]<0)return;int w[M],cnt=0;for(int b=a+1;b<m;b++)if(rem[b]>0)w[cnt++]=b;int need=rem[a];if(need>cnt)return;
 if(z>=8&&cnt>=4){for(int j=0;j<4;j++){int lo=0,hi=0;for(int i=a;i<m;i++)if(rem[i]>0){int vals[M],c=0;for(int h=a;h<m;h++)if(h!=i&&rem[h]>0)vals[c++]=coef[min(i,h)][max(i,h)][j];if(rem[i]>c)return;sort(vals,vals+c);for(int k=0;k<rem[i];k++){lo+=vals[k];hi+=vals[c-1-k];}}if(2*cur[j]+lo>0||2*cur[j]+hi<0)return;}}
 for(int mask=0;mask<(1<<cnt);mask++)if(pc(mask)==need){rem[a]=0;for(int i=0;i<cnt;i++)if(mask>>i&1){int b=w[i];edge(a,b,true);rem[b]--;for(int j=0;j<4;j++)cur[j]+=coef[a][b][j];}zin(a+1);for(int i=0;i<cnt;i++)if(mask>>i&1){int b=w[i];edge(a,b,false);rem[b]++;for(int j=0;j<4;j++)cur[j]-=coef[a][b][j];}rem[a]=need;if(found)return;}}
void prep(){port++;
 for(int i=0;i<m;i++)d[i]=pc(ad[i]&31u)-pc(ad[i]&224u);
 int v0=0;for(int v=0;v<5;v++){int s=0;for(U b=ad[v];b;b&=b-1)s+=d[ct(b)];if(v==0)v0=s;else if(s!=v0)return;}
 port2++;for(int v=0;v<5;v++)for(int i=0;i<m;i++)x[v][i]=d[i]-2*bool(ad[i]>>v&1);
 for(int v=1;v<5;v++){int s=0;for(int a=0;a<m;a++)for(U b=U(ad[a])&(~0u<<(a+1));b;b&=b-1){int j=ct(b);s+=x[v][a]*x[v][j]-x[0][a]*x[0][j];}cur[v-1]=s;for(int a=8;a<m;a++)for(int b=a+1;b<m;b++)coef[a][b][v-1]=x[v][a]*x[v][b]-x[0][a]*x[0][b];}
 zin(8);
}
void toZ(int a){if(found)return;if(a==8){prep();return;}int need=rem[a];if(need<0||need>z)return; // columns with identical prefixes are exchangeable; select first entries in each group.
 for(int mask=0;mask<(1<<z);mask++)if(pc(mask)==need){bool ok=true;for(U u=before[a];u;u&=u-1){U x=rowmask[ct(u)]^mask;if(x&&(mask&(x&-x))){ok=false;break;}}if(!ok)continue;rowmask[a]=mask;for(int j=1;j<z;j++)if(ad[8+j]==ad[7+j]&&(mask>>j&1)&&!(mask>>(j-1)&1)){ok=false;break;}if(!ok)continue;for(int j=0;j<z;j++)if((mask>>j&1)&&rem[8+j]<=0){ok=false;break;}if(!ok)continue;for(int j=0;j<z;j++)if(mask>>j&1){edge(a,8+j,true);rem[8+j]--;}rem[a]=0;toZ(a+1);rem[a]=need;for(int j=0;j<z;j++)if(mask>>j&1){edge(a,8+j,false);rem[8+j]++;}if(found)return;}}
void toW(int a){if(found)return;if(a==5){for(int i=5;i<8;i++)if(rem[i]<0||rem[i]>z)return;if(!canonical_port())return;toZ(0);return;}int dv=pc(ad[a]&31u),need=dv-kdiff,cz=3-dv-need;if(need<0||need>3||cz<0||cz>z)return;for(int mask=0;mask<8;mask++)if(pc(mask)==need){bool ok=true;for(int j=0;j<3;j++)if((mask>>j&1)&&rem[5+j]<=0){ok=false;break;}if(!ok)continue;for(int j=0;j<3;j++)if(mask>>j&1){edge(a,5+j,true);rem[5+j]--;}rem[a]=cz;toW(a+1);for(int j=0;j<3;j++)if(mask>>j&1){edge(a,5+j,false);rem[5+j]++;}if(found)return;}}
int main(int argc,char**argv){if(argc<2)return 1;z=atoi(argv[1]);m=8+z;n=m+2;if(argc>2)viarg=atoi(argv[2]);if(argc>3)wiarg=atoi(argv[3]);if(argc>4)karg=atoi(argv[4]);if(z<0||z>15||viarg>=34||wiarg>=4)return 1;auto V=reps(5),W=reps(3);assert(V.size()==34&&W.size()==4);for(int vi=0;vi<34;vi++){if(viarg>=0&&vi!=viarg)continue;fill(ad,ad+M,0);int k=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++,k++)if(V[vi]>>k&1)edge(i,j,true);if(any_of(ad,ad+5,[](int a){return pc(a)>3;}))continue;for(int wi=0;wi<4;wi++){if(wiarg>=0&&wi!=wiarg)continue;k=0;for(int i=5;i<8;i++)for(int j=i+1;j<8;j++,k++)edge(i,j,W[wi]>>k&1);prep_perms();for(int i=5;i<8;i++)rem[i]=3-pc(ad[i]);for(int i=8;i<m;i++)rem[i]=4;for(kdiff=-3;kdiff<=3;kdiff++){if(karg!=100&&kdiff!=karg)continue;toW(0);if(found)break;}if(found)break;}if(found)break;}cout<<"n "<<n<<" V "<<viarg<<" W "<<wiarg<<" k "<<karg<<" port "<<port<<" port2 "<<port2<<" leaf "<<leaf<<" mom3 "<<mom3<<" tri "<<tri<<" allmom "<<allmom<<" sig "<<sigpass<<" iso "<<iso<<"\n";}
