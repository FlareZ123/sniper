// Exact joint twist/offset search for every normalized rank-two composite H=N G.
// GF(4)=GF(2)[z]/(z^2+z+1), GF(64)=GF(4)[t]/(t^3+z).
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif
using namespace std; using U=uint64_t;
int m[64][64],iv[64],sq[64],isq[64],q[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
int idx[64][64],ann[64],hn[64],scale_h[64]; U lexmask[64][64],slopes[64];
int mul(int a,int b){int z[3]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++){int t=q[a>>(2*i)&3][b>>(2*j)&3];if(i+j>=3)t=q[t][2];z[(i+j)%3]^=t;}return z[0]+4*z[1]+16*z[2];}
int trace(int a){return a&3;}
int dot(int c,int x){return trace(m[c][x]);}
int H(int h,int z){return ((z>>2)&3)^m[h][z>>4];}
int pop(U&x){int j=__builtin_ctzll(x);x&=x-1;return j;}
U shift(U x,int s){U y=0;while(x)y|=1ULL<<(pop(x)^s);return y;}
struct Tables {int h,b; U M[64][64];}; vector<Tables> tabs; vector<int> reps,osize;
void init(){for(int a=0;a<64;a++)for(int b=0;b<64;b++)m[a][b]=mul(a,b);for(int a=0;a<64;a++){sq[a]=m[a][a];isq[sq[a]]=a;if(a)for(int b=1;b<64;b++)if(m[a][b]==1)iv[a]=b;}
 for(int f=0;f<64;f++)for(int s=0;s<64;s++)lexmask[f][s]=shift(~0ULL<<f,s);
 for(int h=4;h<64;h++){
  int cnt=0;for(int c=1;c<64;c++)if(!trace(c)&&!dot(c,h)){if(!ann[h])ann[h]=c;cnt++;}assert(cnt==3);
  for(int z=1;z<64;z++)slopes[h]|=1ULL<<m[H(h,z)][iv[z]];
  int a=sq[H(h,isq[4])],b=sq[H(h,isq[16])];assert(a);scale_h[h]=a;hn[h]=m[b][iv[a]];assert(hn[h]>=4);
 }
 tabs.reserve(3720);
 for(int h=4;h<64;h++)for(int b=2;b<64;b++){Tables T{};T.h=h;T.b=b;int c=ann[h],delta=b^1;for(int p=1;p<64;p++){U M=0;for(int f=0;f<64;f++){
  if(!dot(c,m[f][iv[p]])||!dot(c,m[f^delta][iv[p]]))continue;
  if((slopes[h]>>m[1^f][iv[p]]&1)||(slopes[h]>>m[b^f][iv[p]]&1))continue;
  M|=1ULL<<f;}
  for(int s=0;s<64;s++)T.M[p][s]=shift(M,s);
 }idx[h][b]=tabs.size();tabs.push_back(T);}
 assert(tabs.size()==3720);vector<bool>seen(tabs.size());
 for(int j=0;j<(int)tabs.size();j++)if(!seen[j]){int h=tabs[j].h,b=tabs[j].b;vector<int>orb;for(int k=0;k<6;k++){for(int v:{b,iv[b]})orb.push_back(idx[h][v]);h=hn[h];b=sq[b];}assert(h==tabs[j].h&&b==tabs[j].b);sort(orb.begin(),orb.end());orb.erase(unique(orb.begin(),orb.end()),orb.end());assert(orb[0]==j);for(int v:orb){assert(!seen[v]);seen[v]=true;}reps.push_back(j);osize.push_back(orb.size());}
 assert(reps.size()==319&&accumulate(osize.begin(),osize.end(),0)==3720);
 // Verify automorphism and endpoint-shift-swap actions against all allowed masks.
 for(auto &t:tabs){auto &s=tabs[idx[hn[t.h]][sq[t.b]]];auto &r=tabs[idx[t.h][iv[t.b]]];for(int p=1;p<64;p++)for(int f=0;f<64;f++){bool a=t.M[p][0]>>f&1;assert(a==bool(s.M[m[sq[p]][scale_h[t.h]]][0]>>sq[f]&1));assert(a==bool(r.M[m[p][iv[t.b]]][0]>>m[f][iv[t.b]]&1));}}
 // Independent direct tests of representative masks. Set a=1, beta(a)=p.
 for(int j:reps){auto &t=tabs[j];for(int p=1;p<64;p++)for(int f=0;f<64;f++){
  bool good=true;for(int x=0;x<64&&good;x++)if(dot(ann[t.h],x)==0){int v=m[p][x]^f;if(!v||v==(t.b^1))good=false;}
  for(int w=1;w<64&&good;w++)for(int b:{1,t.b})if(!(m[b^f][w]^m[p][H(t.h,w)])){good=false;break;}
  assert(good==bool(t.M[p][0]>>f&1));
 }}
 cerr<<"tables "<<tabs.size()<<" representatives "<<reps.size()<<" direct masks and symmetry checks PASS\n";
}
struct Joint {const Tables *T;int B[64],F[64],bcol[6],fcol[6],p0,f0;U nodes[7]={};
 bool dfs(int d,U span){nodes[d]++;if(d==6)return true;int n=1<<d;U bmask=~span;while(bmask){int b=pop(bmask);U can=~0ULL;for(int i=0;i<n&&can;i++){int p=m[n^i][B[i]^b];if(p<p0){can=0;break;}U z=T->M[p][F[i]];if(p==p0)z&=lexmask[f0][F[i]];can&=z;}if(!can)continue;
  U sp=span;for(int i=0;i<n;i++){B[n+i]=B[i]^b;sp|=1ULL<<B[n+i];}bcol[d]=b;
  while(can){int f=pop(can);fcol[d]=f;for(int i=0;i<n;i++)F[n+i]=F[i]^f;if(dfs(d+1,sp))return true;}
 }return false;}
 bool run(const Tables&t){T=&t;B[0]=F[0]=0;for(int p=1;p<64;p++){p0=p;B[1]=bcol[0]=p;U mask=T->M[p][0];while(mask){f0=pop(mask);F[1]=fcol[0]=f0;if(dfs(1,1ULL|(1ULL<<p)))return true;}}return false;}
};
int main(int argc,char**argv){init();int l=argc>1?atoi(argv[1]):0,r=argc>2?atoi(argv[2]):reps.size();assert(l>=0&&l<=r&&r<=(int)reps.size());atomic<bool>done(false);U allnodes=0;int tested=0;auto st=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic) reduction(+:allnodes,tested)
 for(int i=l;i<r;i++){if(done)continue;int j=reps[i];Joint s{};bool ok=s.run(tabs[j]);U nodes=accumulate(s.nodes,s.nodes+7,0ULL);allnodes+=nodes;tested++;
  #pragma omp critical
  {cerr<<"rep "<<i<<" table "<<j<<" h "<<tabs[j].h<<" b "<<tabs[j].b<<" orbit "<<osize[i]<<" slopes "<<__builtin_popcountll(slopes[tabs[j].h])<<" nodes ";for(int d=1;d<=6;d++)cerr<<s.nodes[d]<<",";cerr<<" result "<<ok<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";if(ok){done=true;cout<<"WITNESS h="<<tabs[j].h<<" b="<<tabs[j].b<<" beta/f ";for(int k=0;k<6;k++)cout<<s.bcol[k]<<":"<<s.fcol[k]<<" ";cout<<"\n";for(int a=1;a<64;a++)assert(tabs[j].M[m[a][s.B[a]]][0]>>s.F[a]&1);cout.flush();}}
 }
 cerr<<"TOTAL range "<<l<<":"<<r<<" tested "<<tested<<" nodes "<<allnodes<<" found "<<done<<"\n";
}
