// Independent half-bridge replay: full left/right suffix states, no subset dominance.
#define main forward_main
#include "chain_bridges113.cpp"
#undef main
struct Record{U64 code,key;int cost;};
struct Node{U64 all,any;int left,right,best;};
struct Trie {
 vector<Record> rec; vector<Node> nodes;
 int root=-1; 
 int build(int lo,int hi){
  int ix=nodes.size();nodes.push_back({0,0,-1,-1,lo});
  if(hi-lo==1){nodes[ix].all=nodes[ix].any=rec[lo].code;return ix;}
  U64 dif=rec[lo].code^rec[hi-1].code; if(!dif)throw runtime_error("duplicates");
  int bit=63-__builtin_clzll(dif);U64 split=(rec[hi-1].code>>bit)<<bit;
  int mid=lower_bound(rec.begin()+lo,rec.begin()+hi,split,[](const Record&a,U64 b){return a.code<b;})-rec.begin();
  if(mid<=lo||mid>=hi)throw runtime_error("split");
  int l=build(lo,mid),r=build(mid,hi);auto x=nodes[l],y=nodes[r];
  nodes[ix]={x.all&y.all,x.any|y.any,l,r,rec[x.best].cost<=rec[y.best].cost?x.best:y.best};return ix;
 }
 void prepare(){sort(rec.begin(),rec.end(),[](auto&a,auto&b){return a.code!=b.code?a.code<b.code:a.cost<b.cost;});rec.erase(unique(rec.begin(),rec.end(),[](auto&a,auto&b){return a.code==b.code;}),rec.end());if(!rec.empty()){nodes.reserve(2*rec.size());root=build(0,rec.size());}}
 static bool conflict(U64 c,const vector<U64>&m){for(U64 a:m){U64 x=c&a;if(x&(x-1))return true;}return false;}
 int query(int n,U64 bad,const vector<U64>&m,int cap) const {
  if(n<0)return -1;const Node& a=nodes[n];if(rec[a.best].cost>cap||(a.all&bad)||conflict(a.all,m))return -1;
  if(!(a.any&bad)&&!conflict(a.any,m))return a.best;
  if(a.left<0)return -1;
  int l=a.left,r=a.right;if(rec[nodes[l].best].cost>rec[nodes[r].best].cost)swap(l,r);
  int x=query(l,bad,m,cap);if(x>=0)cap=rec[x].cost-1;
  int y=query(r,bad,m,cap);return y>=0?y:x;
 }
 int query(U64 bad,const vector<U64>&m,int cap)const{return query(root,bad,m,cap);}
};
static U64 spread(U64 x){x=(x|(x<<16))&0x0000ffff0000ffffull;x=(x|(x<<8))&0x00ff00ff00ff00ffull;x=(x|(x<<4))&0x0f0f0f0f0f0f0f0full;x=(x|(x<<2))&0x3333333333333333ull;x=(x|(x<<1))&0x5555555555555555ull;return x;}
static U64 unspread(U64 x){x&=0x5555555555555555ull;x=(x|(x>>1))&0x3333333333333333ull;x=(x|(x>>2))&0x0f0f0f0f0f0f0f0full;x=(x|(x>>4))&0x00ff00ff00ff00ffull;x=(x|(x>>8))&0x0000ffff0000ffffull;x=(x|(x>>16))&0x00000000ffffffffull;return x;}
static int swapc(int c){return ((c&1)<<1)|(c>>1);}
static string assemble(Bridge& b,const Record&f,const Record&g,unordered_map<U64,Info>&mp){string s=b.path(f.key,mp),t=b.path(g.key,mp);reverse(t.begin(),t.end());for(char&c:t)c=char('0'+swapc(c-'0'));return s+t+"3";}
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: meet r total-cap\n";return 2;}int r=atoi(argv[1]),cap=atoi(argv[2]);if(r<1||r>4||cap<1||cap>1000)return 2;Bridge b(r);int M=cap/2; // extra-hole jump makes both halves see a hole, saving Q in the cost sum
 cerr<<"total cap="<<cap<<" half cap="<<M<<"\n";
 unordered_map<U64,Info>mp;mp.reserve(4000000);vector<vector<U64>>buckets(M+1);mp[b.start]={b.start,0,3};buckets[0].push_back(b.start);uint64_t done=0,edges=0;array<Trie,6>tries;
 auto begin=chrono::steady_clock::now();
 for(int cost=0;cost<=M;cost++){
  for(U64 key:buckets[cost]){auto it=mp.find(key);if(it->second.cost!=cost)continue;done++;U64 a,d;bool h;int res;b.unpack(key,a,d,h,res);U64 sat=0;for(int s:b.S)sat|=a<<s;sat&=d;U64 code=spread(d)|(spread(sat)<<1);tries[3*int(h)+res].rec.push_back({code,key,cost});
   for(int c=0;c<4;c++){if(c==3&&!h)continue;if(!b.legal(a,d,c))continue;int nc=cost+1+(c==0&&h?b.Q:0);if(nc>M)continue;U64 aa=a,dd=d;b.shift(aa,dd,c);bool hh=c==0?true:c==3?false:h;U64 k=b.pack(aa,dd,hh,(res+1)%3);++edges;auto[j,ins]=mp.try_emplace(k,Info{key,uint16_t(nc),uint8_t(c)});if(ins||j->second.cost>nc){if(!ins)j->second={key,uint16_t(nc),uint8_t(c)};buckets[nc].push_back(k);}}
  }
  vector<U64>().swap(buckets[cost]);if(cost%20==0)cerr<<"half cost="<<cost<<" settled="<<done<<" states="<<mp.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 cout<<"HALF COMPLETE cap="<<M<<" states="<<done<<" transitions="<<edges<<"\n"<<flush;
 size_t signatures=0,nodes=0;for(int g=0;g<6;g++){tries[g].prepare();signatures+=tries[g].rec.size();nodes+=tries[g].nodes.size();cerr<<"group="<<g<<" records="<<tries[g].rec.size()<<" nodes="<<tries[g].nodes.size()<<"\n";}
 cout<<"SIGNATURES "<<signatures<<" TRIE NODES "<<nodes<<"\n"<<flush;
 struct Ptr {int g,i;};vector<Ptr> order;order.reserve(signatures);for(int g=0;g<6;g++)for(int i=0;i<int(tries[g].rec.size());i++)order.push_back({g,i});sort(order.begin(),order.end(),[&](Ptr x,Ptr y){return tries[x.g].rec[x.i].cost<tries[y.g].rec[y.i].cost;});
 int best[3]={0,cap+1,cap+1};uint64_t queries=0;Ptr fp[3]{},gp[3]{};size_t iter=0;
 vector<U64> jm(b.U);for(int i=0;i<b.U;i++)for(int s:b.S)if(s>i)jm[i]|=1ull<<(2*(s-i-1));
 for(Ptr f:order){const Record&x=tries[f.g].rec[f.i];++iter;int h=f.g/3,rr=f.g%3;U64 d=unspread(x.code),sat=unspread(x.code>>1),bad=0;vector<U64>conf;
  U64 once=0,twice=0,blocked=0;for(int i=0;i<b.U;i++)if(d>>i&1){U64 v=jm[i];twice|=once&v;once|=v;if(sat>>i&1)blocked|=v;else if(v&(v-1))conf.push_back(v);}
  bad=twice|blocked|((once&~(twice|blocked))<<1);
  for(int g=0;g<6;g++){int hh=g/3;if(!hh)continue; // use symmetry: if exactly one half has a hole, put it on the right
   if(h && 2*x.cost+b.Q+1>cap)continue; // for two hole-seeing halves, the cheaper can be on the left
   int res=(rr+g%3+1)%3;if(!res)continue;int penalty=1+(h&&hh?b.Q:0);int maxcost=min(cap,best[res]-1)-x.cost-penalty;if(maxcost<0)continue;auto&tree=tries[g];if(tree.root<0||tree.rec[tree.nodes[tree.root].best].cost>maxcost)continue;++queries;int j=tree.query(bad,conf,maxcost);if(j<0)continue;auto&y=tree.rec[j];int total=x.cost+y.cost+penalty;if(total>=best[res])throw runtime_error("query cap");string word=assemble(b,x,y,mp);b.check(word,total,res);best[res]=total;fp[res]=f;gp[res]={g,j};cerr<<"new best res="<<res<<" cost="<<total<<" f="<<x.cost<<" g="<<y.cost<<" iter="<<iter<<"\n";
  }
  if(iter%100000==0)cerr<<"join iter="<<iter<<"/"<<order.size()<<" queries="<<queries<<" best="<<best[1]<<","<<best[2]<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 cout<<"MEET COMPLETE cap="<<cap<<" half="<<M<<" best1="<<(best[1]>cap?-1:best[1])<<" best2="<<(best[2]>cap?-1:best[2])<<" queries="<<queries<<"\n";
}
