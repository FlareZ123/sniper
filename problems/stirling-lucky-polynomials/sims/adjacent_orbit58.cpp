// Literal reverse-history census, n<=8 (four-bit exact word/label fields).
// Greedy disjoint adjacent-double matching, both parity orbit signatures.
#include <bits/stdc++.h>
using namespace std;
using u64=uint64_t;
struct Pair { u64 w,s; bool operator==(const Pair&o) const {return w==o.w&&s==o.s;} };
struct Hash{size_t operator()(const Pair&p) const {return p.w^(p.s*0x9e3779b97f4a7c15ULL);}};
int n; vector<int> c,init; vector<pair<int,int>> pairs;vector<int> W,H;
unordered_map<Pair,u64,Hash> seen[2];long long cnt=0;
void fail(int pi,u64 old){
 cout<<"collision pi="<<pi<<" init ";for(int a:init)cout<<a;
 cout<<" pairs ";for(auto [a,b]:pairs)cout<<a<<","<<b<<" ";
 cout<<"\nw ";for(int d:W)cout<<d<<",";
 cout<<"\nh ";for(int a:H)cout<<a<<",";
 cout<<"\nold ";for(int i=(int)H.size()-1;i>=0;i--)cout<<((old>>(4*i))&15)<<",";
 cout<<endl;exit(1);
}
void dfs(int left,u64 word,u64 hist){
 if(!left){
  cnt++;
  for(int pi=0;pi<2;pi++){
   vector<int>s;for(int i=0;i<(int)W.size();i++)if(W[i]%2==pi)s.push_back(H[i]);
   for(auto [a,b]:pairs){
    auto x=find(s.begin(),s.end(),a),y=find(s.begin(),s.end(),b);
    assert(x!=s.end()&&y!=s.end());
    if(x>y)swap(*x,*y);
   }
   u64 sk=0;for(int a:s)sk=(sk<<4)|a;
   auto [it,neww]=seen[pi].emplace(Pair{word,sk},hist);
   if(!neww&&it->second!=hist)fail(pi,it->second);
  }
  return;
 }
 int q[32],h=0,hs=-1;
 for(int i=0;i<n;i++){h=max(0,h+c[i]-1);q[i]=h;if(c[i]==1)hs=i;}
 for(int i=n;h;i++)q[i]=--h;
 for(int j=max(0,hs);j<n;j++)if(c[j]&&(j==hs||c[j]==2)){
  int b=j;while(q[b])b++;int d=b-j;
  assert(d<16);
  --c[j];W.push_back(d);H.push_back(j);
  dfs(left-1,(word<<4)|d,(hist<<4)|j);
  H.pop_back();W.pop_back();++c[j];
 }
}
void states(int j,int r){
 if(j==n){
  pairs.clear();
  for(int i=0;i+1<n;){
   if(c[i]==2&&c[i+1]==2){pairs.push_back({i,i+1});i+=2;}
   else i++;
  }
  if(pairs.empty())return;
  init=c;seen[0].clear();seen[1].clear();dfs(r,0,0);return;
 }
 for(c[j]=0;c[j]<=2;c[j]++)states(j+1,r+c[j]);
}
int main(int argc,char**argv){
 assert(argc==2);
 int limit=atoi(argv[1]);assert(1<=limit&&limit<=8);
 for(n=1;n<=limit;n++){c.resize(n);states(0,0);cerr<<n<<" "<<cnt<<" PASS\n";}
}
