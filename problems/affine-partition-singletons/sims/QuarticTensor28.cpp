// Residual centered quartic tensor test using exact direction-profile domains.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>
#include <map>
using namespace std;
constexpr int Q=17,K=4,ND=18,SZ=4913;
int inv[Q],pw[Q][8];
int mod(int x){x%=Q;return x<0?x+Q:x;}
using Root=array<int,K>;using Coeff=array<int,3>;using Eval=array<int,ND>;
Coeff es(Root a){array<int,5>e={1};for(int u:a)for(int j=K;j>0;j--)e[j]=mod(e[j]+u*e[j-1]);assert(e[1]==0);return {e[2],e[3],e[4]};}
int code(Coeff e){return (e[0]*Q+e[1])*Q+e[2];}
Coeff decode(int c){return {c/(Q*Q),c/Q%Q,c%Q};}
int val(const vector<int>&c,int m){if(m==Q)return c.back();int z=0;for(int j=(int)c.size()-1;j>=0;j--)z=mod(z*m+c[j]);return z;}
int rowpow(int m,int j,int d){return m==Q?(j==d):pw[m][j];}
vector<Root> roots;int lookup[SZ];int fullsq[SZ],nsmin[SZ],nsmax[SZ];uint32_t masks[Q][Q],smasks[Q][Q];
uint64_t tests=0,passed=0,splitpass=0,nonsplit=0,pairpass=0;map<int,uint64_t> splitdist;map<pair<int,int>,uint64_t> passdist;
bool factors(const array<Coeff,ND>&a,const vector<int>&ds){int x=ds[0],y=ds[1];auto r=roots[lookup[code(a[x])]],s=roots[lookup[code(a[y])]];do{Root u,v;for(int i=0;i<K;i++){if(y==Q){v[i]=s[i];u[i]=mod(r[i]-x*v[i]);}else if(x==Q){v[i]=r[i];u[i]=mod(s[i]-y*v[i]);}else{v[i]=mod((s[i]-r[i])*inv[mod(y-x)]);u[i]=mod(r[i]-x*v[i]);}}bool ok=true;for(int m=0;m<ND&&ok;m++){Root t;for(int i=0;i<K;i++)t[i]=m==Q?v[i]:mod(u[i]+m*v[i]);ok=es(t)==a[m];}if(ok)return true;}while(next_permutation(s.begin(),s.end()));return false;}
// DP on number of full directions; use all integer square sums in nonfull min/max intervals (relaxation).
bool pairbound(const array<Coeff,ND>&a){bool dp[19][1459]={};dp[0][0]=true;int hi=0,nd=0;
 for(auto e:a){int c=code(e);bool nx[19][1459]={};for(int f=0;f<=nd;f++)for(int s=0;s<=hi;s++)if(dp[f][s]){if(fullsq[c])nx[f+1][s+fullsq[c]]=true;if(nsmax[c])for(int j=nsmin[c];j<=nsmax[c];j+=2)nx[f][s+j]=true;}nd++;hi+=max(fullsq[c],nsmax[c]);assert(hi<1459);for(int f=0;f<=nd;f++)for(int s=0;s<=hi;s++)dp[f][s]=nx[f][s];}
 return dp[10][798]||dp[11][798];}
void check(const Eval&e2,const Eval&e3,const Eval&e4){tests++;array<Coeff,ND>a;vector<int> ds;int nf=0;for(int m=0;m<ND;m++){int z=e4[m];if(!(masks[e2[m]][e3[m]]>>z&1))return;a[m]={e2[m],e3[m],z};int c=code(a[m]);if(lookup[c]>=0)ds.push_back(m);nf+=nsmax[c]>0;}passed++;if(ds.size()<10||nf<7)return;splitpass++;splitdist[ds.size()]++;if(!pairbound(a))return;pairpass++;if(factors(a,ds))return;nonsplit++;passdist[{(int)ds.size(),nf}]++;printf("NONSPLIT dirs %zu nonfull %d",ds.size(),nf);for(int m=0;m<ND;m++)printf(" %d",code(a[m]));puts("");}
int basis[5][ND],nodes[5];Eval e2,e3;uint32_t domains[ND];
void interp(int d,Eval &e){if(d==5){check(e2,e3,e);return;}int m=nodes[d];uint32_t b=domains[m];while(b){int v=__builtin_ctz(b);b&=b-1;Eval z=e;for(int j=0;j<ND;j++)z[j]=mod(z[j]+v*basis[d][j]);interp(d+1,z);}}
int main(int argc,char**argv){for(int a=1;a<Q;a++)for(int b=1;b<Q;b++)if(a*b%Q==1)inv[a]=b;for(int a=0;a<Q;a++){pw[a][0]=1;for(int j=1;j<=7;j++)pw[a][j]=mod(pw[a][j-1]*a);}
 fill(lookup,lookup+SZ,-1);fill(nsmin,nsmin+SZ,1000000);
 for(int a=0;a<Q;a++)for(int b=a;b<Q;b++)for(int c=b;c<Q;c++){int d=mod(-a-b-c);if(d<c)continue;Root u={a,b,c,d};int z=code(es(u));lookup[z]=roots.size();roots.push_back(u);int counts[Q];fill(counts,counts+Q,1);for(int v:u)counts[v]++;for(int v:counts)fullsq[z]+=v*v;}
 const char* path=argc>1?argv[1]:"k4.out";FILE*f=fopen(path,"r");assert(f);int c,mn,mx,z0,z1;unsigned long long n;int rows=0;while(fscanf(f," P %d %d %d %d %d %llu",&c,&mn,&mx,&z0,&z1,&n)==6){rows++;Coeff e=decode(c);for(int a=1;a<Q;a++){Coeff s;for(int j=0;j<3;j++)s[j]=mod(e[j]*pw[a][j+2]);int z=code(s);nsmin[z]=min(nsmin[z],mn);nsmax[z]=max(nsmax[z],mx);}}fclose(f);assert(rows==22);
 for(int z=0;z<SZ;z++){auto e=decode(z);if(fullsq[z]||nsmax[z])masks[e[0]][e[1]]|=1u<<e[2];if(fullsq[z])smasks[e[0]][e[1]]|=1u<<e[2];}
 fprintf(stderr,"roots %zu allowed %d nonsplit profiles %d\n",roots.size(),(int)count_if(masks[0],masks[0]+Q,[](auto x){return x!=0;}),(int)count_if(nsmax,nsmax+SZ,[](int x){return x>0;}));
 vector<vector<int>> E2={{0,0,0},{1,0,0},{3,0,0},{0,1,0},{1,0,14}};
 int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):5;
 for(int r=start;r<end;r++){for(int m=0;m<ND;m++)e2[m]=val(E2[r],m);uint64_t prefixes=0;
 for(int i=0;i<Q*Q*Q*Q;i++){int j=i;vector<int> p(4);for(int k=0;k<4;k++){p[k]=j%Q;j/=Q;}int poss=0;bool ok=true;for(int m=0;m<ND;m++){e3[m]=val(p,m);domains[m]=masks[e2[m]][e3[m]];if(!domains[m]){ok=false;break;}poss+=smasks[e2[m]][e3[m]]!=0;}if(!ok||poss<10)continue;prefixes++;
 array<int,ND>order;for(int m=0;m<ND;m++)order[m]=m;sort(order.begin(),order.end(),[](int a,int b){return __builtin_popcount(domains[a])<__builtin_popcount(domains[b]);});for(int k=0;k<5;k++)nodes[k]=order[k];
 for(int k=0;k<5;k++){int a=nodes[k];for(int m=0;m<ND;m++){int z=1;for(int h=0;h<5;h++)if(h!=k){int b=nodes[h];auto det=[](int x,int y){return x==Q?(y==Q?0:1):y==Q?16:mod(x-y);};z=mod(z*det(m,b)*inv[det(a,b)]);}basis[k][m]=z;}}
 Eval zero={};interp(0,zero);
 }fprintf(stderr,"REP %d prefixes %llu tests %llu pass %llu 10split7nonfull %llu pair %llu nonsplit %llu\n",r,(unsigned long long)prefixes,(unsigned long long)tests,(unsigned long long)passed,(unsigned long long)splitpass,(unsigned long long)pairpass,(unsigned long long)nonsplit);}
 for(auto [k,v]:splitdist)fprintf(stderr,"split %d %llu\n",k,(unsigned long long)v);for(auto [k,v]:passdist)fprintf(stderr,"nonsplit %d/%d %llu\n",k.first,k.second,(unsigned long long)v);
}
