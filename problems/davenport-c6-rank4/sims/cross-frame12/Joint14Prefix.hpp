// Exact blocked-set prefix search. Include after Joint14's vector tables.
#include <limits>
struct Blocked625 {
 static constexpr uint32_t MASK=(1u<<25)-1;
 array<uint32_t,25> b{};
 bool get(int x) const {return (b[x/25]>>(x%25))&1u;}
 void set(int x){b[x/25]|=1u<<(x%25);}
 bool operator==(const Blocked625& x)const{return b==x.b;}
};
struct Shift625 {
 int x=0,y=0;uint32_t low=Blocked625::MASK;array<int,25> dst{};
 Blocked625 apply(const Blocked625& s,bool merge=false)const{
  Blocked625 t;if(merge)t=s;
  for(int i=0;i<25;i++){
   uint32_t z=s.b[i];
   if(x)z=((z&low)<<x)|((z&~low)>>(5-x));
   if(y)z=((z<<y)|(z>>(25-y)))&Blocked625::MASK;
   t.b[dst[i]]|=z;
  }
  return t;
 }
};
Shift625 shifts625[V];array<int,4> rayvals[V];int raypos[V];
uint8_t raycap[16][16];
int maxray(int allow,int domain,int ss=1,int start=1,int depth=0){
 int best=depth;if(depth==4)return best;
 for(int a=start;a<=4;a++)if(domain>>(a-1)&1){
  int t=((ss<<a)|(ss>>(5-a)))&31;
  if(t&~(allow<<1))continue;
  best=max(best,maxray(allow,domain,ss|t,a,depth+1));
 }
 return best;
}
void initPrefix625(){
 for(int a=0;a<V;a++){
  auto& s=shifts625[a];s.x=dig[a][0];s.y=5*dig[a][1];s.low=0;
  for(int j=0;j<25;j++)if(j%5<5-s.x)s.low|=1u<<j;
  for(int j=0;j<25;j++)s.dst[j]=(j%5+dig[a][2])%5+5*((j/5+dig[a][3])%5);
  if(a){int k=0;while(!dig[a][k])k++;raypos[a]=dig[a][k]-1;rayvals[lineid[a]][raypos[a]]=a;}
 }
 for(int a=0;a<16;a++)for(int d=0;d<16;d++)raycap[a][d]=maxray(a,d);
 // Translation permutation checked on independent sparse/dense sets for every shift.
 for(int fixture=0;fixture<5;fixture++){
  Blocked625 b;for(int z=0;z<V;z++)if((z*17+z*z*3+fixture*11)%23<1+fixture*5)b.set(z);
  for(int a=0;a<V;a++){
   auto t=shifts625[a].apply(b);auto m=shifts625[a].apply(b,true);
   for(int z=0;z<V;z++){
    assert(t.get(add[z][a])==b.get(z));
    assert(m.get(add[z][a])==(b.get(z)||b.get(add[z][a])));
   }
  }
 }
}
struct Prefix {
 vector<int> dom;array<bool,V> forbidden{};array<int,V> counts{};
 uint64_t nodes=0,prunes=0,memoHits=0;
 int target=12;
 struct Memo {Blocked625 b;uint64_t hash=0;int start=-1,depth=-1;};
 vector<Memo> memo;
 static constexpr size_t MEMOSIZE=1u<<18;
 uint64_t hash(const Blocked625& b,int start,int depth)const{
  uint64_t h=0x9e3779b97f4a7c15ull+start+uint64_t(depth)*V;
  for(auto x:b.b)h=(h^x)*0x100000001b3ull;
  return h;
 }
 bool dfs(int depth,int start,const Blocked625& b){
  nodes++;if(depth==target)return true;
  if(start>=int(dom.size())){prunes++;return false;}
  uint64_t h=hash(b,start,depth);auto& hit=memo[h&(MEMOSIZE-1)];
  if(hit.hash==h&&hit.start==start&&hit.depth==depth&&hit.b==b){memoHits++;return false;}
  int cap=0;
  array<int,V> can;int nc=0;
  for(int j=start;j<int(dom.size());){
   int l=lineid[dom[j]],d=0;
   while(j<int(dom.size())&&lineid[dom[j]]==l){
    int a=dom[j];if(counts[l]<4&&!b.get(a)){can[nc++]=j;d|=1<<raypos[a];}j++;
   }
   if(d){
    int allow=0;for(int k=0;k<4;k++)if(!b.get(rayvals[l][k]))allow|=1<<k;
    cap+=min(4-counts[l],int(raycap[allow][d]));
   }
  }
  if(cap>=target-depth){
   for(int i=0;i<nc;i++){
    int j=can[i],a=dom[j],l=lineid[a];
    counts[l]++;auto t=shifts625[neg[a]].apply(b,true);
    bool ok=dfs(depth+1,j,t);counts[l]--;if(ok)return true;
   }
  }else prunes++;
  hit={b,h,start,depth};return false;
 }
 bool search(int depth,int start,const vector<int>& ss){
  assert(depth==0&&start==0&&ss==vector<int>{0});
  sort(dom.begin(),dom.end(),[](int a,int b){return pair<int,int>{lineid[a],raypos[a]}<pair<int,int>{lineid[b],raypos[b]};});
  Blocked625 b;for(int x=0;x<V;x++)if(forbidden[x])b.set(x);
  assert(b.get(0));memo.resize(MEMOSIZE);return dfs(0,0,b);
 }
};
// A direct subset-set recursion, without a line-capacity prune or memoization.
bool slowCheck(const vector<int>& dom,const array<bool,V>& forbidden,int target,int depth,int start,const vector<int>& ss){
 if(depth==target)return true;
 for(int j=start;j<int(dom.size());j++){
  int a=dom[j];bool ok=true;for(int t:ss)if(forbidden[add[a][t]]){ok=false;break;}
  if(!ok)continue;
  auto next=ss;array<bool,V> seen{};for(int t:ss)seen[t]=true;
  for(int t:ss){int x=add[a][t];if(!seen[x]){seen[x]=true;next.push_back(x);}}
  if(slowCheck(dom,forbidden,target,depth+1,j,next))return true;
 }
 return false;
}
void selftestPrefix625(){
 // Exhaust all line masks/domains against direct recursion on a 4-point line.
 for(int a=0;a<16;a++)for(int d=0;d<16;d++){
  array<bool,V> F{};F[0]=true;vector<int> D;
  for(int k=1;k<=4;k++){if(!(a>>(k-1)&1))F[k]=true;if(d>>(k-1)&1)D.push_back(k);}
  for(int t=1;t<=5;t++)assert(slowCheck(D,F,t,0,0,{0})==(raycap[a][d]>=t));
 }
 // General 4D deterministic fixtures with nontrivial blocked sets.
 uint32_t state=9341857;
 auto rnd=[&](){state=1664525u*state+1013904223u;return state;};
 for(int k=0;k<40;k++){
  Prefix f;f.target=1+k%7;f.forbidden[0]=true;
  for(int j=1;j<V;j++)if(rnd()%7==0)f.forbidden[j]=true;
  for(int j=0;j<8;j++){int a=1+rnd()%(V-1);if(find(f.dom.begin(),f.dom.end(),a)==f.dom.end())f.dom.push_back(a);}
  sort(f.dom.begin(),f.dom.end());bool expect=slowCheck(f.dom,f.forbidden,f.target,0,0,{0});
  assert(f.search(0,0,{0})==expect);
 }
 cerr<<"blocked translations / all ray masks / reference DFS tests PASS\n";
}
