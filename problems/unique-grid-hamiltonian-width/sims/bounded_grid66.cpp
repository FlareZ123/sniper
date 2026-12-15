#define main grid_exact_main
#include "grid_exact66.cpp"
#undef main
struct Rec { uint8_t cost; uint64_t ways; };
using Dict=unordered_map<string,Rec>;
struct BoundDP{
 int m,B,full;bool nonextreme;Graph g;
 vector<uint8_t> scratch;vector<vector<u16>> touch;vector<u16> mtouch;vector<int> cost,charge,ref;
 BoundDP(int m,int B,bool noext):m(m),B(B),full((1<<m)-1),nonextreme(noext),g(m),touch(1<<m),cost(1<<m){
    g.states();g.local_patterns(B,false);g.transitions();scratch.resize(size_t(1<<m)*g.S);
    for(int mask=0;mask<=full;mask++)cost[mask]=m-__builtin_popcount(unsigned(mask));
    charge.resize(g.S);ref.resize(g.S);ref[0]=0;
    for(int i=1;i<g.S;i++){auto p=g.st[i];for(int j=0;j<m;j++)if(p[j]>=0)charge[i]+=j%2?-1:1;vector<int> q(m,-1);for(int j=0;j<m;j++)if(p[j]>=0)q[m-1-j]=m-1-p[j];ref[i]=g.ix.at(g.encode(q));}
 }
 void advance(const string&v,Rec record,Dict&next){
    int spent=record.cost,rem=B-spent;
    for(size_t p=0;p<v.size();p+=2){int z=Graph::decode(v,p),a=z>>1,count=(z&1)+1;
       for(auto tr:g.trans[a]){
          if(cost[tr.mask]>rem || abs(charge[tr.dest])>2*(rem-cost[tr.mask]) || (nonextreme && abs(charge[tr.dest])==m/2))continue;
          size_t h=size_t(tr.mask)*g.S+tr.dest;auto &x=scratch[h];
          if(!x){if(touch[tr.mask].empty())mtouch.push_back(tr.mask);touch[tr.mask].push_back(tr.dest);}
          x=min(2,int(x)+count*tr.count);
       }
    }
    for(auto mask:mtouch){auto&a=touch[mask];bool one=false;size_t base=size_t(mask)*g.S;int d=spent+cost[mask];
       sort(a.begin(),a.end());string s;s.reserve(a.size()*2);vector<u16> rv;rv.reserve(a.size());
       for(auto i:a){int val=scratch[base+i];assert(val==1||val==2);one|=(val==1);Graph::append(s,u16(2*i+val-1));rv.push_back(u16(2*ref[i]+val-1));scratch[base+i]=0;}
       if(one){sort(rv.begin(),rv.end());string r;r.reserve(s.size());for(auto z:rv)Graph::append(r,z);if(r<s)s.swap(r);auto [it,fresh]=next.emplace(move(s),Rec{uint8_t(d),record.ways});if(!fresh){if(d<it->second.cost)it->second=Rec{uint8_t(d),record.ways};else if(d==it->second.cost){assert(UINT64_MAX-it->second.ways>=record.ways);it->second.ways+=record.ways;}}}
       a.clear();
    }
    mtouch.clear();
 }
 void run(int maxn,int limit){
    Dict cur;string e;Graph::append(e,2);cur[e]=Rec{0,1};
    for(int a=1;a<=maxn;a++){
       Dict next;int ctr=0;
       for(auto&[v,w]:cur){advance(v,w,next);if(++ctr%10000==0)cerr<<"col="<<a<<" processed="<<ctr<<" / "<<cur.size()<<" next="<<next.size()<<"\n";if(next.size()>size_t(limit)){cerr<<"Limit reached; incomplete.\n";return;}}
       cur.swap(next);int val=INF;uint64_t ways=0;vector<size_t> bycost(B+1);for(auto&[v,w]:cur){bycost[w.cost]++;if(Graph::decode(v,0)==0){if(w.cost<val)val=w.cost,ways=w.ways;else if(w.cost==val){assert(UINT64_MAX-ways>=w.ways);ways+=w.ways;}}}
       cout<<"n="<<a<<" states="<<cur.size()<<" bycost=";for(auto x:bycost)cout<<x<<",";cout<<" M="<<(val==INF?-1:val)<<" ways="<<ways<<"\n"<<flush;
       if(cur.empty()){cout<<"EMPTY absorbing frontier: no future solution <= "<<B<<" deletions\n";return;}
    }
 }
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):12,B=argc>2?atoi(argv[2]):4,n=argc>3?atoi(argv[3]):40,limit=argc>4?atoi(argv[4]):2000000;assert(m%2==0&&m<=12);bool noext=argc>5?atoi(argv[5]):false;BoundDP(m,B,noext).run(n,limit);}
