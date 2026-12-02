#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_map>
#include <chrono>
using namespace std;
using U=uint64_t;
struct State{int f;array<U,4>m{};bool operator==(const State&o)const{return f==o.f&&m==o.m;}};
struct Hash{size_t operator()(const State&s)const{U h=1469598103934665603ULL;h^=s.f;h*=1099511628211ULL;for(U x:s.m){h^=x;h*=1099511628211ULL;}return h;}};
struct Op{int r,e;};
vector<Op>ops;
int tab[12][2][128]; array<array<U,4>,256> lower;
int sat(int x){return min(2,x);}
int code(const array<int,3>&x,int h){return x[0]+4*x[1]+16*x[2]+64*h;}
array<int,3>dec(int c){return {c&3,(c>>2)&3,(c>>4)&3};}
int local(int c,Op op,int b){
 auto x=dec(c),y=x;
 int w=b?3:0;
 for(int i=0;i<3;i++)if(op.e>>i&1){
  if(!b)w+=x[i]==3;
  if(y[i]!=3)y[i]=sat(y[i]+b);
 }
 if(y[op.r]==1)return -1;
 y[op.r]=sat(w);if(b)y[op.r]=3;
 return code(y,bool(c&64)||b);
}
void setb(array<U,4>&m,int j){m[j/64]|=1ULL<<(j%64);}
void setup_lower(){
 for(int a=0;a<256;a++)for(int b=0;b<256;b++){
  if(a==b)continue;
  if((b&192)&~(a&192))continue;
  auto x=dec(a),y=dec(b);bool ok=true;
  for(int i=0;i<3;i++)if(x[i]!=y[i]&&(x[i]!=2||y[i]==3))ok=false;
  if(ok)setb(lower[a],b);
 }
}
void reduce_mask(State&s){
 array<U,4>remove{};
 for(int z=0;z<4;z++){
  U m=s.m[z];
  while(m){int j=64*z+__builtin_ctzll(m);m&=m-1;
   for(int k=0;k<4;k++)remove[k]|=lower[j][k];
  }
 }
 for(int z=0;z<4;z++)s.m[z]&=~remove[z];
}
bool bad(const State&s){
 U m=s.m[3];
 while(m){
  int j=__builtin_ctzll(m);m&=m-1;
  if(j==(s.f&63))return true;
  auto x=dec(j);bool good=true;for(int a:x)if(a==1||a==3)good=false;
  if(good)return true;
 }
 return false;
}
bool accept(const State&s){
 if(!(s.f&64))return false;
 for(int x:dec(s.f))if(x==1)return false;
 U m=s.m[3];while(m){int j=__builtin_ctzll(m);m&=m-1;bool good=true;for(int x:dec(j))if(x==1)good=false;if(good)return false;}
 return true;
}
State advance(State s,int op,int b){
 int f=tab[op][b][s.f];if(f<0)return {-1,{}};
 State t{f,{}};
 for(int z=0;z<4;z++){
  U m=s.m[z];
  while(m){int j=64*z+__builtin_ctzll(m);m&=m-1;
   for(int a=0;a<=b;a++){int k=tab[op][a][j&127];if(k>=0)setb(t.m,k|((j&128)||a!=b?128:0));}
  }
 }
 if(bad(t))return {-1,{}};
 reduce_mask(t);return t;
}
State init(int edges,int sel){
 int a[3]{};int k=0;
 for(int i=0;i<3;i++)for(int j=0;j<i;j++,k++)if(edges>>k&1){a[i]|=1<<j;a[j]|=1<<i;}
 auto fc=[&](int f){array<int,3>x;for(int i=0;i<3;i++)x[i]=f>>i&1?3:sat(__builtin_popcount(unsigned(a[i]&f)));return code(x,bool(f));};
 State s{fc(sel),{}};
 for(int f=0;f<8;f++)if((f&sel)==f)setb(s.m,fc(f)|(f!=sel?128:0));
 if(bad(s))return {-1,{}};
 reduce_mask(s);return s;
}
int main(int argc,char**argv){
 setup_lower();
 for(int i=0;i<3;i++)for(int e=0;e<8;e++)if(e>>i&1)ops.push_back({i,e});assert(ops.size()==12);
 for(int op=0;op<12;op++)for(int b=0;b<2;b++)for(int s=0;s<128;s++)tab[op][b][s]=local(s,ops[op],b);
 vector<State>states;unordered_map<State,int,Hash>ids;
 auto add=[&](State s){if(s.f<0)return -1;auto it=ids.find(s);if(it!=ids.end())return it->second;int i=states.size();states.push_back(s);ids.emplace(s,i);return i;};
 vector<array<int,8>>initial(8);
 for(int e=0;e<8;e++)for(int f=0;f<8;f++)initial[e][f]=add(init(e,f));
 auto start=chrono::steady_clock::now();
 int cap=argc>1?stoi(argv[1]):2000000;
 vector<array<int,24>>trans;vector<char>acc;
 for(size_t i=0;i<states.size();i++){
  State s=states[i];array<int,24>row;
  for(int op=0;op<12;op++)for(int b=0;b<2;b++)row[2*op+b]=add(advance(s,op,b));
  trans.push_back(row);acc.push_back(accept(s));
  if(i%10000==0)cerr<<"RAW "<<i<<" / "<<states.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if((int)states.size()>cap){cerr<<"CAP"<<endl;return 3;}
 }
 int N=states.size();cerr<<"RAW FINAL "<<N<<endl;
 vector<char>good=acc;bool change=true;
 while(change){change=false;for(int i=0;i<N;i++)if(!good[i])for(int j:trans[i])if(j>=0&&good[j]){good[i]=1;change=true;break;}}
 vector<int>P;for(int i=0;i<N;i++)if(good[i])P.push_back(i);cerr<<"PRODUCTIVE "<<P.size()<<endl;
 vector<int>cls(N,-1),ncls(N,-1);for(int i:P)cls[i]=acc[i];
 int K=0;
 while(true){
  vector<pair<array<int,25>,int>> sigs;for(int i:P){
   array<int,25>s;s[0]=cls[i];
   for(int op=0;op<12;op++){
    int a=trans[i][2*op],b=trans[i][2*op+1];
    s[1+2*op]=a<0?-1:cls[a];s[2+2*op]=b<0?-1:cls[b];
   }
   sigs.emplace_back(s,i);
  }
  sort(sigs.begin(),sigs.end());K=0;
  for(size_t j=0;j<sigs.size();j++){if(j==0||sigs[j].first!=sigs[j-1].first)K++;ncls[sigs[j].second]=K-1;}
  int old=*max_element(cls.begin(),cls.end())+1;cls=ncls;
  cerr<<"QUOTIENT "<<K<<endl;if(K==old)break;
 }
 vector<array<int,24>>qt(K);for(auto&x:qt)x.fill(-2);
 vector<int>a(K,-1);
 for(int i:P){
  int c=cls[i],x=acc[i];assert(a[c]<0||a[c]==x);a[c]=x;
  for(int op=0;op<24;op++){int j=trans[i][op],r=j<0?-1:cls[j];assert(qt[c][op]==-2||qt[c][op]==r);qt[c][op]=r;}
 }
 vector<array<int,3>>ps;array<int,3>p{0,1,2};do{ps.push_back(p);}while(next_permutation(p.begin(),p.end()));
 vector<vector<int>>qperm(6,vector<int>(K,-1));
 vector<vector<int>>opperm(6,vector<int>(12,-1));
 auto pc=[&](int c,const array<int,3>&p){int x=c&192;for(int i=0;i<3;i++)x|=((c>>(2*i))&3)<<(2*p[i]);return x;};
 for(int z=0;z<6;z++){
  for(int i:P){State s{pc(states[i].f,ps[z]),{}};for(int k=0;k<4;k++){U m=states[i].m[k];while(m){int j=64*k+__builtin_ctzll(m);m&=m-1;setb(s.m,pc(j,ps[z]));}}auto it=ids.find(s);assert(it!=ids.end()&&good[it->second]);int c=cls[i],d=cls[it->second];assert(qperm[z][c]<0||qperm[z][c]==d);qperm[z][c]=d;}
  for(int op=0;op<12;op++){int r=ps[z][ops[op].r],e=0;for(int i=0;i<3;i++)if(ops[op].e>>i&1)e|=1<<ps[z][i];for(int j=0;j<12;j++)if(ops[j].r==r&&ops[j].e==e)opperm[z][op]=j;assert(opperm[z][op]>=0);}
  for(int i=0;i<K;i++){assert(a[qperm[z][i]]==a[i]);for(int op=0;op<12;op++)for(int b=0;b<2;b++){int j=qt[i][2*op+b],r=qt[qperm[z][i]][2*opperm[z][op]+b];assert(r==(j<0?-1:qperm[z][j]));}}
 }
 cerr<<"FINAL K "<<K<<" accept "<<count(a.begin(),a.end(),1)<<endl;
 ofstream out(argc>2?argv[2]:"zf3quot.txt");out<<K<<" "<<12<<endl;
 for(auto&v:qperm){for(int x:v)out<<x<<" ";out<<endl;}
 for(auto&v:opperm){for(int x:v)out<<x<<" ";out<<endl;}
 for(int x:a)out<<x<<" ";out<<endl;
 for(auto&v:initial){for(int x:v)out<<(x<0?-1:cls[x])<<" ";out<<endl;}
 for(auto&v:qt){for(int x:v)out<<x<<" ";out<<endl;}
}
