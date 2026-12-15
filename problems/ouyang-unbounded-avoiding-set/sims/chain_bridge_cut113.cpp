// Exact compressed half-bridge reachability, including monotone dominance.
// Usage: bridge_cut r cap lengthWeight extraHoleWeight (lengthWeight=0 or 1).
#define main forward_main
#include "chain_bridges113.cpp"
#undef main
static U64 spread(U64 x){x=(x|(x<<16))&0x0000ffff0000ffffull;x=(x|(x<<8))&0x00ff00ff00ff00ffull;x=(x|(x<<4))&0x0f0f0f0f0f0f0f0full;x=(x|(x<<2))&0x3333333333333333ull;x=(x|(x<<1))&0x5555555555555555ull;return x;}
static U64 unspread(U64 x){x&=0x5555555555555555ull;x=(x|(x>>1))&0x3333333333333333ull;x=(x|(x>>2))&0x0f0f0f0f0f0f0f0full;x=(x|(x>>4))&0x00ff00ff00ff00ffull;x=(x|(x>>8))&0x0000ffff0000ffffull;x=(x|(x>>16))&0x00000000ffffffffull;return x;}
struct Record{U64 code;int parent,cost;uint8_t sym,h,phase;};
struct Candidate{U64 code;int parent;uint8_t sym,h,phase;};
struct Node{U64 all,any;int left,right,best;int8_t bit;};
struct Trie {
 vector<Node> nodes;vector<Record>* rec;int root=-1;uint64_t visits=0;
 Trie():rec(nullptr){}
 int leaf(int j){int n=nodes.size();U64 c=(*rec)[j].code;nodes.push_back({c,c,-1,-1,j,-1});return n;}
 int merge(int a,int b,int bit){int n=nodes.size();auto x=nodes[a],y=nodes[b];nodes.push_back({x.all&y.all,x.any|y.any,a,b,(*rec)[x.best].cost<=(*rec)[y.best].cost?x.best:y.best,int8_t(bit)});return n;}
 int insert(int n,int j){if(n<0)return leaf(j);U64 key=(*rec)[j].code;auto a=nodes[n];U64 dif=key^a.any;int bit=dif?63-__builtin_clzll(dif):-1;if(bit>a.bit){int l=leaf(j);return (key>>bit&1)?merge(n,l,bit):merge(l,n,bit);}if(a.bit<0)throw runtime_error("duplicate leaf");if(key>>a.bit&1)a.right=insert(a.right,j);else a.left=insert(a.left,j);auto x=nodes[a.left],y=nodes[a.right];a.all=x.all&y.all;a.any=x.any|y.any;a.best=(*rec)[x.best].cost<=(*rec)[y.best].cost?x.best:y.best;nodes[n]=a;return n;}
 void insert(int j){root=insert(root,j);}
 bool dominated(int n,U64 bad){if(n<0)return false;++visits;const Node&a=nodes[n];if(a.all&bad)return false;if(!(a.any&bad))return true;if(a.left<0)return false;if(bad>>a.bit&1)return dominated(a.left,bad);return dominated(a.left,bad)||dominated(a.right,bad);}
 bool dominated(U64 code){return dominated(root,~code);}
 static bool conflict(U64 c,const vector<U64>&m){for(U64 a:m){U64 x=c&a;if(x&(x-1))return true;}return false;}
 int query(int n,U64 bad,const vector<U64>&m,int cap) const {
  if(n<0)return -1;const Node& a=nodes[n];if((*rec)[a.best].cost>cap||(a.all&bad)||conflict(a.all,m))return -1;
  if(!(a.any&bad)&&!conflict(a.any,m))return a.best;
  if(a.left<0)return -1;
  int l=a.left,r=a.right;if((*rec)[nodes[l].best].cost>(*rec)[nodes[r].best].cost)swap(l,r);
  int x=query(l,bad,m,cap);if(x>=0)cap=(*rec)[x].cost-1;
  int y=query(r,bad,m,cap);return y>=0?y:x;
 }
 int query(U64 bad,const vector<U64>&m,int cap)const{return query(root,bad,m,cap);}
};
string path(const vector<Record>&r,int i){string s;while(r[i].parent>=0){s+=char('0'+r[i].sym);i=r[i].parent;}reverse(s.begin(),s.end());return s;}
string assemble(const vector<Record>&r,int i,int j){string s=path(r,i),t=path(r,j);reverse(t.begin(),t.end());for(char&c:t){int a=c-'0';c=char('0'+((a&1)<<1)+(a>>1));}return s+t+"3";}
int main(int argc,char**argv){
 if(argc!=5){cerr<<"usage: bridge_cut r cap lengthWeight extraHoleWeight\n";return 2;}int r=atoi(argv[1]),cap=atoi(argv[2]),unit=atoi(argv[3]),W=atoi(argv[4]);if(r<1||r>4||cap<0||unit<0||unit>1||W<1)return 2;Bridge b(r);int M=cap/2;U64 full=b.full;U64 a,d;bool h;int phase;b.unpack(b.start,a,d,h,phase);U64 sat=0;for(int s:b.S)sat|=a<<s;sat&=d;U64 initial=spread(d)|(spread(sat)<<1);
 vector<Record> rec;rec.reserve(1000000);array<Trie,6>tries;for(auto&t:tries)t.rec=&rec;
 vector<vector<Candidate>> buckets(M+1);buckets[0].push_back({initial,-1,3,0,0});uint64_t seen=0,skipped=0,edges=0;auto begin=chrono::steady_clock::now();
 for(int cost=0;cost<=M;cost++){
  auto&vec=buckets[cost];
  // Smaller bit population first at equal cost improves dominance, but is not needed for correctness.
  sort(vec.begin(),vec.end(),[](const Candidate&x,const Candidate&y){int a=__builtin_popcountll(x.code),b=__builtin_popcountll(y.code);return a!=b?a<b:x.code<y.code;});
  // Indexed loop (copy candidate) also processes zero-cost extensions to closure.
  for(size_t vi=0;vi<vec.size();++vi){Candidate x=vec[vi];++seen;auto&tree=tries[3*int(x.h)+x.phase];if(tree.dominated(x.code)){++skipped;continue;}int ix=rec.size();rec.push_back({x.code,x.parent,cost,x.sym,x.h,x.phase});tree.insert(ix);U64 d=unspread(x.code),sat=unspread(x.code>>1);
   for(int c=0;c<4;c++){if(c==3&&!x.h)continue;U64 hits=(c&1)?d&b.mask:0;if((hits&(hits-1))||(hits&sat)||(c==3&&hits))continue;int nc=cost+unit+(c==0&&x.h?W:0);if(nc>M)continue;U64 dd=((d<<1)|(c>>1))&full,ss=(((sat|hits)<<1)|(c==3))&full;bool hh=c==0?true:c==3?false:x.h;U64 code=spread(dd)|(spread(ss)<<1);++edges;buckets[nc].push_back({code,ix,uint8_t(c),uint8_t(hh),uint8_t((x.phase+1)%3)});}
  }
  vector<Candidate>().swap(vec);if(cost%100==0||cost==M)cerr<<"cost="<<cost<<" accepted="<<rec.size()<<" visited="<<seen<<" skipped="<<skipped<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 uint64_t visits=0;for(auto&t:tries)visits+=t.visits;cout<<"CUT HALF cap="<<M<<" accepted="<<rec.size()<<" candidates="<<seen<<" skipped="<<skipped<<" transitions="<<edges<<" dominance_nodes="<<visits<<"\n"<<flush;
 int best[3]={0,cap+1,cap+1};uint64_t queries=0;vector<U64> jm(b.U);for(int i=0;i<b.U;i++)for(int s:b.S)if(s>i)jm[i]|=1ull<<(2*(s-i-1));
 for(int ix=0;ix<int(rec.size());ix++){const auto&x=rec[ix];int rr=x.phase;U64 d=unspread(x.code),sat=unspread(x.code>>1),bad=0;vector<U64>conf;U64 once=0,twice=0,blocked=0;for(int i=0;i<b.U;i++)if(d>>i&1){U64 v=jm[i];twice|=once&v;once|=v;if(sat>>i&1)blocked|=v;else if(v&(v-1))conf.push_back(v);}bad=twice|blocked|((once&~(twice|blocked))<<1);
  // By reflection symmetry we can put a hole-seeing prefix on the right,
  // and for two hole-seeing prefixes we can put the cheaper one on the left.
  for(int g=3;g<6;g++){if(x.h&&2*x.cost+W+unit>cap)continue;int res=(rr+g%3+1)%3;if(!res)continue;int penalty=unit+(x.h?W:0);int maxcost=min(cap,best[res]-1)-x.cost-penalty;if(maxcost<0)continue;auto&tree=tries[g];if(tree.root<0||rec[tree.nodes[tree.root].best].cost>maxcost)continue;++queries;int j=tree.query(bad,conf,maxcost);if(j<0)continue;int total=x.cost+rec[j].cost+penalty;string word=assemble(rec,ix,j);int extra=0;bool seenHole=false;for(char c:word){if(c=='0'){extra+=seenHole;seenHole=true;}if(c=='3')seenHole=false;}if(total!=unit*int(word.size())+W*extra)throw runtime_error("joined cost mismatch");b.check(word,word.size()+b.Q*extra,res);cout<<"OBJECTIVE unit="<<unit<<" W="<<W<<" res="<<res<<" cost="<<total<<" length="<<word.size()<<" extra="<<extra<<"\n";best[res]=total;cerr<<"best res="<<res<<" cost="<<total<<" split="<<x.cost<<","<<rec[j].cost<<"\n";}
  if((ix+1)%100000==0)cerr<<"join="<<ix+1<<"/"<<rec.size()<<" queries="<<queries<<" best="<<best[1]<<","<<best[2]<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 cout<<"CUT COMPLETE cap="<<cap<<" half="<<M<<" best1="<<(best[1]>cap?-1:best[1])<<" best2="<<(best[2]>cap?-1:best[2])<<" queries="<<queries<<"\n";
}
