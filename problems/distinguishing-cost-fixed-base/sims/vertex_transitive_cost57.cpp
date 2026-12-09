// Exact base/regular-set tests on vertex-transitive graph6 catalogues, n <= 63.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t;using Perm=vector<int>;
int N;vector<Mask> adj;Mask all;
int pc(Mask x){return __builtin_popcountll(x);}int first(Mask x){return __builtin_ctzll(x);}Mask bit(int x){return Mask(1)<<x;}
vector<Mask> refine(vector<Mask> cls){
 for(;;){vector<Mask> out;for(Mask m:cls){map<vector<int>,Mask> parts;for(Mask k=m;k;k&=k-1){int x=first(k);vector<int> sig;for(Mask c:cls)sig.push_back(pc(adj[x]&c));parts[sig]|=bit(x);}for(auto&[s,p]:parts)out.push_back(p);}if(out.size()==cls.size())return out;cls=move(out);}
}
struct Search{
 vector<Mask> cand;Perm p;Mask used=0;bool found=false;Perm answer;
 Search(const vector<Mask>&cls):cand(N),p(N,-1){for(Mask m:cls)for(Mask z=m;z;z&=z-1)cand[first(z)]=m;}
 bool dfs(int depth,bool nonid){
  if(depth==N){if(nonid){answer=p;return true;}return false;}
  int x=-1,kbest=N+1;Mask best=0;
  for(int a=0;a<N;a++)if(p[a]<0){Mask m=cand[a]&~used;int k=pc(m);if(!k)return false;if(k<kbest){x=a;kbest=k;best=m;if(k==1)break;}}
  assert(x>=0);for(Mask m=best;m;m&=m-1){int y=first(m);p[x]=y;used|=bit(y);vector<Mask> old=cand;for(int a=0;a<N;a++)if(p[a]<0){if(adj[x]&bit(a))cand[a]&=adj[y];else cand[a]&=~adj[y];}if(dfs(depth+1,nonid||x!=y))return true;cand=move(old);used&=~bit(y);p[x]=-1;}
  return false;
 }
};
// Ordered cells are preserved, so all automorphisms preserving original cells
// are retained by iterative equitable refinement.
bool nontriv(vector<Mask> cells,Perm*answer=nullptr){cells.erase(remove(cells.begin(),cells.end(),0),cells.end());auto cls=refine(cells);if(cls.size()==size_t(N))return false;Search s(cls);bool res=s.dfs(0,false);if(res&&answer)*answer=s.answer;return res;}
bool regular(Mask S){return !nontriv({S,all^S});}
int base_pair(){if(!nontriv({1,all^1ull}))return -1;for(int b=1;b<N;b++)if(!nontriv({1,bit(b),all^1ull^bit(b)}))return b;return 0;}
bool twins(){for(int a=1;a<N;a++)if(((adj[0]^adj[a])&~(1ull|bit(a)))==0)return true;return false;}
// Connectedness of an orbital graph can be checked using an exact prescribed
// image of an ordered base, but the simpler direct tests below suffice.
int classify(Mask&witness){
 if(twins())return -3; // no target by twin exclusion lemma, transitive case
 int b=base_pair();if(b==-1)return -1;if(b==0)return -2;
 Mask B=1ull|bit(b);Perm swap;if(!nontriv({B,all^B},&swap)){witness=B;return 2;}
 assert(swap[0]==b&&swap[b]==0);
 // Every set can be moved by some graph automorphism to contain 0,
 // by the catalogue's vertex transitivity. First exhaust all pairs.
 for(int a=1;a<N;a++)if(a!=b&&regular(1ull|bit(a))){witness=1ull|bit(a);return 2;}
 // For a triple containing B, if its third vertex is fixed by the swap,
 // the triple is certainly not regular. All moved third vertices are tested.
 for(int x=1;x<N;x++)if(x!=b&&swap[x]!=x&&regular(B|bit(x))){witness=B|bit(x);return 3;}
 for(int a=1;a<N;a++)if(a!=b)for(int c=a+1;c<N;c++)if(c!=b&&regular(1ull|bit(a)|bit(c))){witness=1ull|bit(a)|bit(c);return 3;}
 for(int a=1;a<N;a++)for(int c=a+1;c<N;c++)for(int d=c+1;d<N;d++)if(regular(1ull|bit(a)|bit(c)|bit(d))){witness=1ull|bit(a)|bit(c)|bit(d);return 4;}
 return 0;
}
void decode(string s){assert(!s.empty()&&s[0]!='~');N=int(s[0])-63;assert(N>=1&&N<=63);int bits=N*(N-1)/2;assert(s.size()==size_t(1+(bits+5)/6));all=bit(N)-1;adj.assign(N,0);int k=0;for(int j=1;j<N;j++)for(int i=0;i<j;i++,k++){int x=int(s[1+k/6])-63;assert(0<=x&&x<64);if(x&(32>>(k%6))){adj[i]|=bit(j);adj[j]|=bit(i);}}int deg=pc(adj[0]);for(Mask a:adj)assert(pc(a)==deg);}
int main(int argc,char**argv){bool all_degrees=argc>1&&string(argv[1])=="all";uint64_t total=0,tested=0;map<int,uint64_t> hist;string s;int order=-1;while(cin>>s){if(s==">>graph6<<")continue;decode(s);if(order==-1)order=N;assert(order==N);total++;if(!all_degrees&&pc(adj[0])*2>N-1)continue;tested++;Mask w=0;int c=classify(w);hist[c]++;if(c==4){cout<<"WITNESS "<<s<<" vertices";for(Mask z=w;z;z&=z-1)cout<<" "<<first(z);cout<<"\n";}}
 cout<<"ORDER "<<order<<" TOTAL "<<total<<" TESTED "<<tested;for(auto[k,v]:hist)cout<<" "<<k<<":"<<v;cout<<"\n";}
