#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <algorithm>
#include <cassert>
using namespace std;
using V=array<int,3>;using U=uint64_t;
constexpr int M=3,SIDE=2*M+1,N=6*SIDE*SIDE*SIDE*2,W=(N+63)/64;
constexpr V Z={0,0,0},B={-1,0,-1},C={-1,-1,0};
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
V neg(V a){for(int&i:a)i=-i;return a;}
V sg(int c,V a){return c?neg(a):a;}
struct State{int n,a;V d;bool flex;};vector<State> st;int base[6][3];
int encode(int n,int a,V d,bool f){if(n<1||n>4||a<0||a>1||n+2*a>4)return -1;for(int x:d)if(abs(x)>M)return -1;return base[n][a]+2*(((d[0]+M)*SIDE+d[1]+M)*SIDE+d[2]+M)+f;}
bool charge(int n,int a,V&d){if(n==1&&(a==1||a==2)){d=Z;return true;}if(n==2&&a==0){d={-1,-1,-1};return true;}if(n==2&&a==1){d=B;return true;}if(n==3&&(a==0||a==1)){d={-2,-1,-1};return true;}if(n==4&&a==0){d={-3,-1,-2};return true;}if(n==5&&a==0){d={-4,-2,-2};return true;}return false;}
struct Bits{array<U,W> b{};void set(int i){b[i/64]|=U(1)<<(i%64);}bool has(int i)const{return (b[i/64]>>(i%64))&1;}bool subset(const Bits&z)const{for(int i=0;i<W;i++)if(b[i]&~z.b[i])return false;return true;}vector<int> ids()const{vector<int>r;for(int j=0;j<W;j++){U x=b[j];while(x){int i=64*j+__builtin_ctzll(x);x&=x-1;if(i%2||!has(i+1))r.push_back(i);}}return r;}};
struct Transition{vector<uint16_t> ids;int mask=0;};
// Mask bits: zero (no flex required), B,-B,C,-C (flex required).
int rootmask(V d,bool f){if(d==Z)return 1;if(!f)return 0;if(d==B)return 2;if(d==neg(B))return 4;if(d==C)return 8;if(d==neg(C))return 16;return 0;}
Transition generate(int i=-1,int j=-1){int k=(i>=0)+(j>=0);int ids[2]={i,j};Transition t;for(int col=0;col<(1<<k);col++){int num[2]={0,0},n[2]={1,1},a[2]={0,0};V d=Z;bool flex=false;for(int h=0;h<k;h++){int c=(col>>h)&1;auto s=st[ids[h]];num[c]++;n[c]+=s.n;a[c]+=s.a;d=add(d,sg(c,s.d));flex|=s.flex;}
  for(int root=0;root<2;root++){int s=(root?3:2)-k;for(int r=root;r<=s;r++){int deg0=num[0]+r+!root,deg1=num[1]+s-r;if(deg0<1||deg0>2||deg1<1||deg1>2)continue;bool f=flex||(s==2&&r==1);int a0=a[0]+r,a1=a[1]+s-r;V d1,d0;if(!charge(n[1],a1,d1))continue;V x=add(d,neg(d1));if(root){if(!charge(n[0],a0,d0))continue;t.mask|=rootmask(add(x,d0),f);}else{int e=encode(n[0],a0,x,f);if(e>=0)t.ids.push_back(e);}}}}
  sort(t.ids.begin(),t.ids.end());t.ids.erase(unique(t.ids.begin(),t.ids.end()),t.ids.end());return t;}
unordered_map<uint32_t,Transition> cache;
const Transition& get(int i=-1,int j=-1){if(i>=0&&j>=0&&i>j)swap(i,j);uint32_t key=uint32_t(i+1)*(N+1)+(j+1);auto it=cache.find(key);if(it==cache.end())it=cache.emplace(key,generate(i,j)).first;return it->second;}
struct Result{Bits b;int mask=0;void absorb(const Transition&t){mask|=t.mask;for(int i:t.ids){b.set(i);if(i%2)b.set(i-1);}}};
Result combine(const vector<int>&a,const vector<int>*b=nullptr){Result r;if(!b){for(int i:a)r.absorb(get(i));}else for(int i:a)for(int j:*b)r.absorb(get(i,j));return r;}
int cat(int s){return s<=2?s:3+(s%2==0);}int want(int c){return c==1||c==3?1:c==2?6:24;}
struct Node{int c;Bits b;vector<int> ids;bool alive=true;};vector<Node> nodes;array<vector<int>,5> anti;
void insert(int c,const Bits&b){auto&A=anti[c];for(int i:A)if(nodes[i].b.subset(b))return;size_t m=0;for(int i:A){if(b.subset(nodes[i].b))nodes[i].alive=false;else A[m++]=i;}A.resize(m);A.push_back(nodes.size());nodes.push_back({c,b,b.ids(),true});}
long long checks=0;
void check(int c,const Result&r){++checks;if((r.mask&want(c))!=want(c)){cerr<<"FAIL category "<<c<<" mask "<<r.mask<<" checks "<<checks<<"\n";exit(1);}}
void covered(int c,const Bits&b){for(int i:anti[c])if(nodes[i].b.subset(b))return;cerr<<"FAIL closure category "<<c<<"\n";exit(2);}
int main(){for(int n=1;n<=4;n++)for(int a=0;a<=1;a++)if(n+2*a<=4){base[n][a]=st.size();for(int x=-M;x<=M;x++)for(int y=-M;y<=M;y++)for(int z=-M;z<=M;z++)for(bool f:{false,true})st.push_back({n,a,{x,y,z},f});}assert(st.size()==N);Result leaf;leaf.absorb(get());check(1,leaf);insert(1,leaf.b);int done=0;for(size_t j=0;j<nodes.size();j++){if(!nodes[j].alive)continue;Node n=nodes[j];done++;int c=cat(1+n.c);auto r=combine(n.ids);check(c,r);insert(c,r.b);vector<int> pool;for(int a=1;a<=4;a++)for(int i:anti[a])pool.push_back(i);for(int i:pool){int e=cat(1+n.c+nodes[i].c);auto q=combine(n.ids,&nodes[i].ids);check(e,q);insert(e,q.b);}if(done%10==0)cout<<"step "<<done<<" nodes "<<nodes.size()<<" checks "<<checks<<" cache "<<cache.size()<<endl;}
  // Directly certify the final antichain is closed and each root operation works.
  vector<int> pool;for(int c=1;c<=4;c++)for(int i:anti[c])pool.push_back(i);covered(1,leaf.b);long long finalchecks=0;for(size_t j=0;j<pool.size();j++){const auto& n=nodes[pool[j]];int c=cat(1+n.c);auto r=combine(n.ids);check(c,r);covered(c,r.b);finalchecks++;for(size_t k=j;k<pool.size();k++){const auto&m=nodes[pool[k]];int e=cat(1+n.c+m.c);auto q=combine(n.ids,&m.ids);check(e,q);covered(e,q.b);finalchecks++;}}
  cout<<"CLOSED states "<<N<<" processed "<<done<<" nodes "<<nodes.size()<<" antichain";for(int c=1;c<=4;c++)cout<<" "<<anti[c].size();cout<<" checks "<<checks<<" finalchecks "<<finalchecks<<" cache "<<cache.size()<<endl;
}
