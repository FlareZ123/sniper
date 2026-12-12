// A71: symmetry-free exact exhaustion of codegree-four edge-root masks at order 22.
#define main root4_local_main
#include "root4local.cpp"
#undef main
#include <map>
#include <unordered_map>
#include <chrono>
uint64_t nodes=0,sets=0,total=0;
struct PairReq{Mask bits;int lo,hi;};
struct MaskSearch{Template z;vector<Mask>m;vector<int>deg,betti;vector<vector<uint8_t>>typ;vector<Mask>su,si;vector<PairReq>req;vector<vector<int>> hits;array<int,N>rem;vector<int>chosen;int h1,slack0,slack1;bool found=false;uint64_t localnodes=0;
 MaskSearch(Template&&zz):z(move(zz)){m=z.masks;sort(m.begin(),m.end());rem=z.rem;h1=z.h1;slack0=z.slack0;slack1=z.slack1;int M=m.size();deg.resize(M);betti.resize(M);for(int i=0;i<M;i++){deg[i]=9-pc(m[i]);betti[i]=edges(z.g,m[i])-pc(m[i])+comps(z.g,m[i]);}
  typ.assign(M,vector<uint8_t>(M));for(int i=0;i<M;i++)for(int j=0;j<=i;j++){Mask C=m[i]&m[j];int c=pc(C);int fl=0;
   if(deg[i]>=1&&deg[j]>=1&&c<=4&&c+min(deg[i]-1,deg[j]-1)>=2&&independent(z.g,C))fl|=1;
   if(c<=8&&c+min(deg[i],deg[j])>=4&&indep_pair(z.g,C&LA)&&indep_pair(z.g,C&LB)&&forest(z.g,C)&&betti[i]+betti[j]<=h1)fl|=2;
   // If i and j are adjacent, a common witness of an existing U--R
   // nonedge cannot connect two vertices in one common-forest component.
   if(fl&1){for(int dir=0;dir<2;dir++){Mask S=m[dir?j:i],T=m[dir?i:j];for(Mask k=T&~S;k;k&=k-1){int x=first(k);Mask F=z.g[x]&S,V=T&F;Mask left=F;while(left){Mask todo=left&-left,comp=0;left^=todo;while(todo){int a=first(todo);todo&=todo-1;comp|=1u<<a;Mask b=z.g[a]&left;todo|=b;left^=b;}if(pc(V&comp)>=2){fl&=~1;break;}}if(!(fl&1))break;}if(!(fl&1))break;}}
   typ[i][j]=typ[j][i]=fl;
  }
  su.assign(M+1,0);si.assign(M+1,U);for(int i=M-1;i>=0;i--){su[i]=su[i+1]|m[i];si[i]=si[i+1]&m[i];}
  for(int x=2;x<N;x++)for(int y=x+1;y<N;y++){int c=pc(z.g[x]&z.g[y]);bool e=z.g[x]>>y&1;int l=max(0,(e?2:4)-c),u=(e?4:8)-c;if(l>0||u<min(rem[x],rem[y]))req.push_back({(1u<<x)|(1u<<y),l,u});}
  hits.resize(M);for(int i=0;i<M;i++)for(int k=0;k<(int)req.size();k++)if((m[i]&req[k].bits)==req[k].bits)hits[i].push_back(k);
 }
 bool finish(){++sets;return true;}
 bool dfs(int start,int slots,int sl0,int sl1){++nodes;++localnodes;if(sl0<0||sl1<0)return false;if(slots==0){if(sl0||sl1)return false;for(int x=2;x<N;x++)if(rem[x])return false;for(auto&r:req)if(r.lo>0||r.hi<0)return false;return finish();}
  if(start>=(int)m.size())return false;Mask must=0,forbid=0;for(int x=2;x<N;x++){int r=rem[x];if(r<0||r>slots)return false;if(r==0)forbid|=1u<<x;else if(r==slots)must|=1u<<x;if(r&&!(su[start]>>x&1))return false;if(r<slots&&(si[start]>>x&1))return false;}for(auto&r:req){if(r.lo>slots||r.hi<0)return false;if(r.lo==slots)must|=r.bits;if(r.lo>0&&(su[start]&r.bits)!=r.bits)return false;if(r.hi<slots&&(si[start]&r.bits)==r.bits)return false;}
  if(must&forbid)return false;
  for(int i=start;i<(int)m.size();i++){Mask S=m[i];if((S&must)!=must||(S&forbid))continue;int a=pc(S&LA)-4,b=pc(S&LB)-4;if(a>sl0||b>sl1)continue;bool ok=true;for(int k:hits[i])if(req[k].hi==0){ok=false;break;}if(!ok)continue;
   // Pairwise compatibility and internal degree feasibility of every row.
   int mand=0,opt=0;for(int k:chosen){auto f=typ[i][k];if(!f){ok=false;break;}mand+=f==1;opt+=bool(f&1);}if(!ok||mand>deg[i]||opt+slots-1<deg[i])continue;
   for(int j=0;j<(int)chosen.size();j++){int k=chosen[j],md=typ[i][k]==1,op=bool(typ[i][k]&1);for(int l=0;l<(int)chosen.size();l++)if(l!=j){auto f=typ[k][chosen[l]];md+=f==1;op+=bool(f&1);}if(md>deg[k]||op+slots-1<deg[k]){ok=false;break;}}if(!ok)continue;
   for(Mask p=S;p;p&=p-1)--rem[first(p)];for(int k:hits[i]){--req[k].lo;--req[k].hi;}chosen.push_back(i);bool yes=dfs(i,slots-1,sl0-a,sl1-b);chosen.pop_back();for(int k:hits[i]){++req[k].lo;++req[k].hi;}for(Mask p=S;p;p&=p-1)++rem[first(p)];if(yes)return true;
  }return false;
 }
};
int main(){
 ifstream f("root4local-survivors.txt");if(!f){cerr<<"missing local census\n";return 2;}int sc,tc,hh,s0,s1,nm;array<int,4>r;while(f>>sc>>tc>>r[0]>>r[1]>>r[2]>>r[3]>>hh>>s0>>s1>>nm){if(nm<1||nm>4096)return 2;vector<Mask>m(nm);for(auto&v:m)if(!(f>>v))return 2;++total;Side s=decode(sc),t=decode(tc);Template z;z.h1=hh;if(!build(s,t,r,z)){cerr<<"INCONSISTENT TEMPLATE\n";return 2;}z.masks=move(m);MaskSearch search(move(z));if(search.dfs(0,8,s0,s1)){cerr<<"OPEN MASK MULTISET at template "<<total<<'\n';return 10;}if(total%10000==0)cerr<<"templates="<<total<<" nodes="<<nodes<<" masksets="<<sets<<'\n';}
 if(!f.eof()||total!=429327)return 2;cerr<<"DONE templates="<<total<<" nodes="<<nodes<<" masksets="<<sets<<'\n';return 0;}
