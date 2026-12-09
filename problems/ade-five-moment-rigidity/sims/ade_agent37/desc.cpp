// Exact complementary D-lattice rank-budget census with signed-residue ball pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint64_t;using I=__int128_t;
constexpr U L=14320487301120ULL,NONE=~U(0);
int N,J,T,B,K;
struct Type{int r;char ty;U key;array<I,8>w;};
vector<Type> types;
vector<vector<U>> suffix,prefix;
U pack(U a,U b,U c,U z){assert(a<2&&b<16&&c<3072&&z<L);return (z<<17)|(c<<5)|(b<<1)|a;}
U add(U x,U y){
 U z=(x>>17)+(y>>17);if(z>=L)z-=L;
 U c=((x>>5)&4095)+((y>>5)&4095);if(c>=3072)c-=3072;
 U b=(((x>>1)&15)+((y>>1)&15))&15;
 return (z<<17)|(c<<5)|(b<<1)|((x^y)&1);
}
U neg(U x){U z=x>>17,c=(x>>5)&4095,b=(x>>1)&15;return pack(x&1,(-b)&15,c?3072-c:0,z?L-z:0);}
I parse(const string&s){I n=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');n=10*n+s[i]-'0';}return neg?-n:n;}
string str(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
bool cap1(int i){return types[i].ty=='A'&&types[i].r==1;}
int nexttype(int i){return i+cap1(i);}
void make_suffix(){
 suffix.assign(T+1,vector<U>(B+1,1));
 for(int i=T-1;i>=0;i--)for(int s=0;s<=B;s++){
  U n=suffix[i+1][s],m=0;
  if(s>=types[i].r)m=suffix[cap1(i)?i+1:i][s-types[i].r];
  assert(NONE-n>=m);suffix[i][s]=n+m;
 }
 prefix.assign(T+1,vector<U>(B+1,1));
 for(int i=0;i<T;i++)for(int s=0;s<=B;s++){
  U n=prefix[i][s],m=0;
  if(s>=types[i].r)m=prefix[cap1(i)?i:i+1][s-types[i].r];
  assert(NONE-n>=m);prefix[i+1][s]=n+m;
 }
 assert(prefix[T][B]==suffix[0][B]);
}
struct Bloom{
 vector<U> a;U mask=0;
 void init(U target){U n=64;while(n<target)n<<=1;a.assign(n/64,0);mask=n-1;}
 void set(U h){U p=h&mask,q=(h>>31)&mask;a[p>>6]|=1ULL<<(p&63);a[q>>6]|=1ULL<<(q&63);}
 bool has(U h)const{U p=h&mask,q=(h>>31)&mask;return (a[p>>6]>>(p&63)&1)&&(a[q>>6]>>(q&63)&1);}
};
struct Rec{U key;int next;uint16_t r;};
vector<Rec> recs;
vector<int> head;
Bloom smallBloom;U hmask;
void small(int i,int rank,U key){
 recs.push_back({key,-1,uint16_t(rank)});
 for(int j=i;j<T&&rank+types[j].r<=B/2;j++)small(nexttype(j),rank+types[j].r,add(key,types[j].key));
}
vector<uint16_t> decode(U ord){
 vector<uint16_t> p;int i=0,s=B/2;
 while(ord){--ord;bool found=false;
  for(int j=i;j<T&&types[j].r<=s;j++){
   int ns=s-types[j].r,ni=nexttype(j);U cnt=suffix[ni][ns];
   if(ord<cnt){p.push_back(j);i=ni;s=ns;found=true;break;}ord-=cnt;
  }assert(found);
 }return p;
}
void prepare_small(){
 U expected=suffix[0][B/2];assert(expected<INT32_MAX);recs.reserve(expected);small(0,0,0);assert(recs.size()==expected);
 U n=1;while(n<2*recs.size())n<<=1;head.assign(n,-1);hmask=n-1;smallBloom.init(12*recs.size());
 for(int i=0;i<int(recs.size());i++){
  U h=mix(recs[i].key),k=h&hmask;
  while(head[k]!=-1&&recs[head[k]].key!=recs[i].key)k=(k+1)&hmask;
  recs[i].next=head[k];head[k]=i;smallBloom.set(h);
 }
}
int lookup(U key){
 U h=mix(key);if(!smallBloom.has(h))return -1;U k=h&hmask;
 while(head[k]!=-1&&recs[head[k]].key!=key)k=(k+1)&hmask;
 return head[k];
}
struct Ball{
 vector<U> keys;vector<uint8_t> cost;Bloom bloom;U mask=0,vis=0,unique=0;
 U expected(){
  vector<U>d(K+1);d[0]=1;
  for(int i=0;i<T&&types[i].r<=K;i++){
   auto old=d;for(int s=0;s<=K;s++)for(int k=1;k<=s/types[i].r&&(!cap1(i)||k<=1);k++){
    U z=old[s-k*types[i].r];assert((NONE-d[s])/2>=z);d[s]+=2*z;
   }
  }
  U sum=0;for(U x:d){assert(NONE-sum>=x);sum+=x;}assert(sum%2);return (sum+1)/2;
 }
 void insert(U key,int c){
  ++vis;key=min(key,neg(key));U h=mix(key),i=h&mask;
  while(keys[i]!=NONE&&keys[i]!=key)i=(i+1)&mask;
  if(keys[i]==NONE){keys[i]=key;cost[i]=c;++unique;bloom.set(h);}else cost[i]=min<int>(cost[i],c);
 }
 void dfs(int i,int c,U key,bool first){
  insert(key,c);
  for(int j=i;j<T&&c+types[j].r<=K;j++){
   int r=types[j].r;U plus=0;
   for(int m=1;c+m*r<=K&&(!cap1(j)||m<=1);m++){
    plus=add(plus,types[j].key);
    dfs(j+1,c+m*r,add(key,plus),false);
    if(!first)dfs(j+1,c+m*r,add(key,neg(plus)),false);
   }
  }
 }
 void prepare(){
  U e=expected(),n=1;while(n<e+e/2+1)n<<=1;
  keys.assign(n,NONE);cost.assign(n,uint8_t(K+1));mask=n-1;bloom.init(10*e);
  dfs(0,0,0,true);assert(vis==e&&unique<=vis&&get(0)==0);
  cout<<"BALL K="<<K<<" expected="<<e<<" visited="<<vis<<" distinct="<<unique<<" slots="<<n<<"\n";cout.flush();
 }
 int get(U key)const{
  key=min(key,neg(key));U h=mix(key);if(!bloom.has(h))return K+1;
  U i=h&mask;while(keys[i]!=NONE&&keys[i]!=key)i=(i+1)&mask;
  return keys[i]==NONE?K+1:cost[i];
 }
}ball;
struct Counts{U nodes=0,covered=0,prunes=0,raw=0,disjoint=0;
 Counts&operator+=(const Counts&o){nodes+=o.nodes;covered+=o.covered;prunes+=o.prunes;raw+=o.raw;disjoint+=o.disjoint;return *this;}};
void match(int rank,U key,const vector<uint16_t>&path,Counts&counts){
 for(int i=lookup(key);i!=-1;i=recs[i].next){
  const auto&s=recs[i];if(s.r>rank||s.r+rank>B)continue;
  auto p=decode(i);int sr=0;U sk=0;for(int j:p){sr+=types[j].r;sk=add(sk,types[j].key);}assert(sr==s.r&&sk==key);
  if(s.r==rank&&!lexicographical_compare(p.begin(),p.end(),path.rbegin(),path.rend()))continue;
  ++counts.raw;
  auto a=p.begin(),e=p.end();auto b=path.rbegin(),f=path.rend();
  while(a!=e&&b!=f&&*a!=*b){if(*a<*b)++a;else ++b;}
  if(a!=e&&b!=f)continue;
  ++counts.disjoint;
  array<I,8>w{};for(int h:p)for(int j=0;j<8;j++)w[j]+=types[h].w[j];
  for(int h:path)for(int j=0;j<8;j++)w[j]-=types[h].w[j];
  for(I x:w){assert(x%L==0);}assert(w[0]==I(L)*(int(s.r)-rank));
  #pragma omp critical
  {cout<<"PAIR small="<<s.r<<" large="<<rank<<" plus:";for(int h:path)cout<<" "<<types[h].ty<<types[h].r;
   cout<<" minus:";for(int h:p)cout<<" "<<types[h].ty<<types[h].r;
   cout<<" D_target:";for(I x:w)cout<<" "<<str(x/L);cout<<"\n";cout.flush();}
 }
}
void large(int i,int rank,U key,vector<uint16_t>&path,Counts&counts){
 ++counts.nodes;
 if(B-rank<=K&&ball.get(key)>B-rank){++counts.prunes;counts.covered+=prefix[i+1][B-rank]-1;return;}
 match(rank,key,path,counts);
 for(int j=i;j>=0;j--)if(rank+types[j].r<=B){
  path.push_back(j);large(j-cap1(j),rank+types[j].r,add(key,types[j].key),path,counts);path.pop_back();
 }
}
struct Job{int next,r;U key;vector<uint16_t>path;};vector<Job> jobs;
int main(int argc,char**argv){
 U l;cin>>N>>J>>l>>T;assert(J==8&&l==L&&N<=250);
 B=argc>1?atoi(argv[1]):120;K=argc>2?atoi(argv[2]):55;
 assert(B>0&&B<=2*N&&K>=0&&K<=65&&K<=B);
 for(int i=0;i<T;i++){Type t;U a,b,c,z;cin>>t.r>>t.ty>>a>>b>>c>>z;t.key=pack(a,b,c,z);
  for(I&x:t.w){string s;cin>>s;x=parse(s);}
  assert(t.w[0]==I(L)*t.r&&t.r>=1&&t.r<=N&&!(t.ty=='A'&&t.r==3));
  assert(i==0||types.back().r<=t.r);types.push_back(t);
 }
 make_suffix();ball.prepare();prepare_small();
 cout<<"B="<<B<<" small="<<recs.size()<<" expected_large="<<suffix[0][B]<<"\n";cout.flush();
 for(int j=0;j<T&&types[j].r<=B;j++)jobs.push_back({j-cap1(j),types[j].r,types[j].key,{uint16_t(j)}});
 sort(jobs.begin(),jobs.end(),[](auto&a,auto&b){return prefix[a.next+1][B-a.r]>prefix[b.next+1][B-b.r];});
 Counts all;all.nodes=1;vector<uint16_t>empty;match(0,0,empty,all);int done=0;
 #pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<int(jobs.size());i++){auto job=jobs[i];Counts c;large(job.next,job.r,job.key,job.path,c);
  #pragma omp critical
  {all+=c;++done;if(done%10==0){cout<<"progress jobs="<<done<<"/"<<jobs.size()<<" visited="<<all.nodes<<" covered="<<all.covered<<" raw="<<all.raw<<" pairs="<<all.disjoint<<"\n";cout.flush();}}}
 assert(all.nodes+all.covered==suffix[0][B]);
 cout<<"COMPLETE B="<<B<<" K="<<K<<" jobs="<<done<<" visited="<<all.nodes<<" covered="<<all.covered<<" prunes="<<all.prunes<<" raw="<<all.raw<<" disjoint="<<all.disjoint<<"\n";
}
