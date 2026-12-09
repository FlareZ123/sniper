#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <immintrin.h>
#include <map>
#include <vector>
using namespace std;using U=__uint128_t;using V=uint64_t;using I=int64_t;
const int QN=1<<21,INF=2147483647;vector<int>q(QN);vector<pair<unsigned,int>>low;
int pc(U x){return __builtin_popcountll(V(x))+__builtin_popcountll(V(x>>64));}
V ext(U x,U m){V l=m;int k=__builtin_popcountll(l);if(k==64)return V(x);return _pext_u64(V(x),l)|(_pext_u64(V(x>>64),V(m>>64))<<k);}
U dep(V x,U m){V l=m;int k=__builtin_popcountll(l);if(k==64)return U(_pdep_u64(x,l));return U(_pdep_u64(x,l))|(U(_pdep_u64(x>>k,V(m>>64)))<<64);}
struct Center{U mask;int k;vector<unsigned>lo,hi;unsigned get(U x)const{V z=ext(x,mask);return lo[z&1023]|hi[z>>10];}};
struct Look{int j;unsigned known;const vector<int>*tab;};
struct Step{U newmask,seen;vector<U>opts;vector<int>check;vector<U>clauses;vector<Look>look;};
vector<Center>C;vector<Step>S;vector<U>clauses;vector<V>counts;map<unsigned,vector<int>>tables;
int n,k,B,nn,a,b,d;V leaves=0;U witness;bool found=false;int maxdepth=0;
const vector<int>* marginal(unsigned m){auto it=tables.find(m);if(it!=tables.end())return &it->second;vector<int>t(1u<<__builtin_popcount(m),INF);for(auto [p,z]:low){unsigned v=_pext_u32(p,m);if(z<t[v])t[v]=z;}return &tables.emplace(m,move(t)).first->second;}
void go(int i,U val,int count,I tot){
 counts[i]++;if(i>maxdepth){maxdepth=i;fprintf(stderr,"depth %d\n",i);}
 if(i==nn){leaves++;if(count==k&&tot<=B){found=true;witness=val;}return;}
 auto &s=S[i];int known=pc(s.seen),remaining=n-known;
 for(U opt:s.opts){int c=count+pc(opt);if(c>k||c+remaining<k)continue;U x=val|opt;I t=tot;bool good=true;
  for(U cl:s.clauses)if(!(x&cl)){good=false;break;}if(!good)continue;
  for(int j:s.check){int z=q[C[j].get(x)];if(z==INF||t+z>B||(i==0&&j==0&&z>B/n)){good=false;break;}t+=z;}if(!good)continue;
  I bound=t;
  for(const Look &l:s.look){unsigned p=C[l.j].get(x)&l.known;int z=INF;if(l.tab)z=(*l.tab)[_pext_u32(p,l.known)];else{unsigned u=((1u<<21)-1)^l.known;for(unsigned y=u;;y=(y-1)&u){z=min(z,q[p|y]);if(y==0)break;}}
   if(z==INF||bound+z>B){good=false;break;}bound+=z;
  }if(!good)continue;
  go(i+1,x,c,t);if(found)return;
 }
}
int main(int argc,char**argv){assert(argc==2);FILE*f=fopen(argv[1],"rb");assert(f&&fread(q.data(),4,QN,f)==QN);fclose(f);int H[7];assert(fread(H,4,7,stdin)==7);a=H[0];b=H[1];d=H[2];n=H[3];k=H[4];B=H[5];int m=H[6];assert(n<=128&&B>=0);C.resize(n);for(int i=0;i<n;++i){array<int,21>p;assert(fread(p.data(),4,21,stdin)==21);auto &c=C[i];c.mask=0;for(int u:p)c.mask|=U(1)<<u;c.k=pc(c.mask);vector<unsigned>bits(c.k);for(int j=0;j<21;++j)bits[pc(c.mask&((U(1)<<p[j])-1))]|=1u<<j;
  c.lo.resize(1024);c.hi.resize(1<<max(0,c.k-10));for(int x=0;x<1024;++x)for(int j=0;j<min(10,c.k);++j)if(x>>j&1)c.lo[x]|=bits[j];for(int x=0;x<(int)c.hi.size();++x)for(int j=10;j<c.k;++j)if(x>>(j-10)&1)c.hi[x]|=bits[j];}
 for(int i=0;i<m;++i){int len;assert(fread(&len,4,1,stdin)==1);U mask=0;for(int j=0;j<len;++j){int x;assert(fread(&x,4,1,stdin)==1);mask|=U(1)<<x;}clauses.push_back(mask);}
 for(unsigned p=0;p<QN;++p)if(q[p]<=B)low.emplace_back(p,q[p]);U seen=0;vector<bool>done(n),cdone(m);while(pc(seen)<n){int best=-1;for(int j=0;j<n;++j)if(C[j].mask&~seen){if(best<0||pc(C[j].mask&seen)>pc(C[best].mask&seen)||(pc(C[j].mask&seen)==pc(C[best].mask&seen)&&pc(C[j].mask&~seen)<pc(C[best].mask&~seen)))best=j;}if(seen==0)best=0;assert(best>=0);Step s;s.newmask=C[best].mask&~seen;seen|=s.newmask;s.seen=seen;int z=pc(s.newmask);for(int j=0;j<(1<<z);++j)s.opts.push_back(dep(j,s.newmask));for(int j=0;j<n;++j)if(!done[j]&&!(C[j].mask&~seen)){done[j]=true;s.check.push_back(j);}
 for(int j=0;j<m;++j)if(!cdone[j]&&!(clauses[j]&~seen)){cdone[j]=true;s.clauses.push_back(clauses[j]);}
 vector<pair<int,int>>ls;for(int j=0;j<n;++j)if(!done[j]){int l=__builtin_popcount(C[j].get(seen));if(l>=10)ls.emplace_back(-l,j);}sort(ls.begin(),ls.end());for(auto [l,j]:ls){unsigned km=C[j].get(seen);s.look.push_back({j,km,l>=-16?marginal(km):nullptr});if(s.look.size()>=12)break;}
 fprintf(stderr,"step %zu new %d, check %zu, look %zu\n",S.size(),z,s.check.size(),s.look.size());S.push_back(move(s));}
 nn=S.size();counts.resize(nn+1);fprintf(stderr,"lattice %d %d %d n %d k %d B %d; low %zu tables %zu\n",a,b,d,n,k,B,low.size(),tables.size());go(0,0,0,0);printf("%s %d %d %d n=%d k=%d B=%d leaves=%llu witness=%llx%016llx counts=",found?"FOUND":"EXCLUDED",a,b,d,n,k,B,(unsigned long long)leaves,(unsigned long long)(witness>>64),(unsigned long long)witness);for(V t:counts)printf("%llu,",(unsigned long long)t);puts("");return found?2:0;}
