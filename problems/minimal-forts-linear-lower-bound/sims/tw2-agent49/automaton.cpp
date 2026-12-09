#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <fstream>
#include <chrono>
using namespace std;
using U=uint64_t;
struct State{int f;U mask;bool operator==(const State&o)const{return f==o.f&&mask==o.mask;}};
struct Hash{size_t operator()(const State&s)const{return hash<U>()(s.mask^(U(s.f)*0x9e3779b97f4a7c15ULL));}};
int Ftab[5][32][32];U Xtab[5][64][64];
vector<State>states;unordered_map<State,int,Hash>ids;
int code(int x,int y,int h){return x+4*y+16*h;}
int sat(int x){return min(2,x);}
int comb(int op,int a,int b){
 int x=a&3,y=(a>>2)&3,h=(a>>4)&1;
 int z=b&3,t=(b>>2)&3,k=(b>>4)&1;
 if(op==0){
  if((x==3)!=(z==3)||(y==3)!=(t==3))return -1;
  return code(x==3?3:sat(x+z),y==3?3:sat(y+t),h|k);
 }
 // left (u,w), right (w,v)
 if((y==3)!=(z==3))return -1;
 int e0=(op-1)/2,e1=(op-1)%2;
 if(y!=3&&sat(y+z+e0*(x==3)+e1*(t==3))==1)return -1;
 return code(x==3?3:sat(x+e0*(y==3)),t==3?3:sat(t+e1*(y==3)),h|k);
}
bool bad(const State&s){
 // A proper nonempty subfort with exactly the same boundary behavior,
 // or an internal proper fort with both boundary vertices omitted,
 // survives every possible surrounding context.
 U m=s.mask;
 while(m){int j=__builtin_ctzll(m);m&=m-1;
  if((j&48)!=48)continue;
  int x=j&3,y=(j>>2)&3;
  if((j&15)==(s.f&15))return true;
  if(x!=3&&y!=3&&x!=1&&y!=1)return true;
 }
 return false;
}
bool accept(const State&s,int e){
 auto valid=[&](int c){int x=c&3,y=(c>>2)&3;if(x!=3)x=sat(x+e*(y==3));if(y!=3)y=sat(y+e*(x==3));return x!=1&&y!=1;};
 if(!(s.f&16)||!valid(s.f))return false;
 U m=s.mask;while(m){int j=__builtin_ctzll(m);m&=m-1;if((j&48)==48&&valid(j))return false;}
 return true;
}
State merge(int op,State a,State b){
 int f=Ftab[op][a.f][b.f];if(f<0)return {-1,0};
 U m=0,am=a.mask;
 while(am){int i=__builtin_ctzll(am);am&=am-1;U bm=b.mask;while(bm){int j=__builtin_ctzll(bm);bm&=bm-1;m|=Xtab[op][i][j];}}
 State s{f,m};if(bad(s))return {-1,0};return s;
}
int add(State s){if(s.f<0)return -1;auto it=ids.find(s);if(it!=ids.end())return it->second;int i=states.size();states.push_back(s);ids.emplace(s,i);return i;}
int main(int argc,char**argv){
 for(int op=0;op<5;op++){
  for(int a=0;a<32;a++)for(int b=0;b<32;b++)Ftab[op][a][b]=comb(op,a,b);
  for(int a=0;a<64;a++)for(int b=0;b<64;b++){int c=comb(op,a&31,b&31);Xtab[op][a][b]=c<0?0:1ULL<<(c|((a|b)&32));}
 }
 vector<int>base;
 for(int a=0;a<2;a++)for(int b=0;b<2;b++){
  int f=code(a?3:0,b?3:0,a|b);U m=0;
  for(int c=0;c<=a;c++)for(int d=0;d<=b;d++)m|=1ULL<<(code(c?3:0,d?3:0,c|d)|((a!=c||b!=d)?32:0));
  base.push_back(add({f,m}));
 }
 auto start=chrono::steady_clock::now();
 int cap=argc>1?stoi(argv[1]):20000;
 for(int i=0;i<(int)states.size();i++){
  if(i%100==0){cerr<<"closure "<<i<<" / "<<states.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
  State a=states[i];
  for(int j=0;j<=i;j++){
   State b=states[j];add(merge(0,a,b));
   for(int op=1;op<5;op++){add(merge(op,a,b));if(i!=j)add(merge(op,b,a));}
   if((int)states.size()>cap){cerr<<"CAP"<<endl;return 3;}
  }
 }
 cerr<<"RAW "<<states.size()<<endl;

 int N=states.size();
 vector<int16_t> tab(size_t(5)*N*N,-1);
 auto at=[&](int op,int i,int j)->int16_t&{return tab[(size_t(op)*N+i)*N+j];};
 for(int op=0;op<5;op++)for(int i=0;i<N;i++)for(int j=0;j<N;j++){
  State s=merge(op,states[i],states[j]);if(s.f>=0){auto it=ids.find(s);assert(it!=ids.end());at(op,i,j)=it->second;}
 }
 vector<char>good(N);
 for(int i=0;i<N;i++)good[i]=accept(states[i],0)||accept(states[i],1);
 bool change=true;while(change){change=false;for(int op=0;op<5;op++)for(int i=0;i<N;i++)for(int j=0;j<N;j++){
  int k=at(op,i,j);if(k>=0&&good[k]){if(!good[i]){good[i]=1;change=true;}if(!good[j]){good[j]=1;change=true;}}
 }}
 vector<int>P;for(int i=0;i<N;i++)if(good[i])P.push_back(i);
 cerr<<"PRODUCTIVE "<<P.size()<<endl;
 vector<int>cls(N,-1),ncls(N,-1);for(int i:P)cls[i]=accept(states[i],0)+2*accept(states[i],1);
 int K=0;
 while(true){
  vector<pair<vector<int16_t>,int>> sigs;for(int i:P){
   vector<int16_t>s;s.reserve(1+10*P.size());s.push_back(cls[i]);
   for(int op=0;op<5;op++)for(int j:P){int a=at(op,i,j),b=at(op,j,i);s.push_back(a<0?-1:cls[a]);s.push_back(b<0?-1:cls[b]);}
   sigs.emplace_back(move(s),i);
  }
  sort(sigs.begin(),sigs.end());K=0;
  for(size_t j=0;j<sigs.size();j++){if(j==0||sigs[j].first!=sigs[j-1].first)K++;ncls[sigs[j].second]=K-1;}
  int old=*max_element(cls.begin(),cls.end())+1;cls=ncls;
  cerr<<"QUOTIENT refinement "<<K<<endl;
  if(K==old)break;
 }
 // Class labels initially may have gaps, so one additional explicit
 // congruence check below is mandatory, regardless of refinement count.
 vector<int>qt(size_t(5)*K*K,-2),a0(K,-1),a1(K,-1),qperm(K,-1),qbase(K),qsel(K,-1);
 auto qat=[&](int op,int i,int j)->int&{return qt[(size_t(op)*K+i)*K+j];};
 auto swcode=[&](int f){return (f&48)|((f&3)<<2)|((f>>2)&3);};
 for(int i:P){
  int c=cls[i],x=accept(states[i],0),y=accept(states[i],1); int ss=((states[i].f&3)==3)+2*(((states[i].f>>2)&3)==3); assert(qsel[c]<0||qsel[c]==ss);qsel[c]=ss;
  assert(a0[c]<0||a0[c]==x);assert(a1[c]<0||a1[c]==y);a0[c]=x;a1[c]=y;
  U m=states[i].mask,nm=0;while(m){int j=__builtin_ctzll(m);m&=m-1;nm|=1ULL<<swcode(j);}
  auto it=ids.find({swcode(states[i].f),nm});assert(it!=ids.end()&&good[it->second]);int d=cls[it->second];assert(qperm[c]<0||qperm[c]==d);qperm[c]=d;
 }
 for(int op=0;op<5;op++)for(int i:P)for(int j:P){
  int k=at(op,i,j),c=k<0?-1:cls[k];int &r=qat(op,cls[i],cls[j]);assert(r==-2||r==c);r=c;
 }
 for(int i=0;i<K;i++){
  assert(qperm[qperm[i]]==i&&a0[qperm[i]]==a0[i]&&a1[qperm[i]]==a1[i]);
  for(int j=0;j<K;j++)for(int op=0;op<5;op++){
   int c=qat(op,i,j),d=c<0?-1:qperm[c];assert(c!=-2);
   if(op==0){assert(qat(0,i,j)==qat(0,j,i));assert(qat(0,qperm[i],qperm[j])==d);}
   else{int e0=(op-1)/2,e1=(op-1)%2,op2=1+2*e1+e0;assert(qat(op2,qperm[j],qperm[i])==d);}
  }
 }
 for(int i:base)if(cls[i]>=0)qbase[cls[i]]++;
 cerr<<"FINAL K "<<K<<" accept "<<count(a0.begin(),a0.end(),1)<<" "<<count(a1.begin(),a1.end(),1)<<endl;
 string qpath=argc>3?argv[3]:"twquot.txt";ofstream qo(qpath);qo<<K<<endl;
 for(int x:qperm)qo<<x<<" ";qo<<endl;for(int x:a0)qo<<x<<" ";qo<<endl;for(int x:a1)qo<<x<<" ";qo<<endl;for(int x:qbase)qo<<x<<" ";qo<<endl;
 for(int op=0;op<5;op++)for(int i=0;i<K;i++){for(int j=0;j<K;j++)qo<<qat(op,i,j)<<" ";qo<<endl;}

 ofstream sel(argc>4?argv[4]:"twsel.txt");for(int x:qsel)sel<<x<<" ";sel<<endl;
 string path=argc>2?argv[2]:"twstates.txt";
 ofstream out(path);out<<states.size()<<endl;for(auto s:states)out<<s.f<<" "<<s.mask<<" "<<accept(s,0)<<" "<<accept(s,1)<<endl;
 for(int x:base)out<<x<<" ";out<<endl;
 return 0;
}
