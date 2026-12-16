// Exact eight-link connected bridge-tree incidence enumeration, C++20/GNU uint128.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using U=__uint128_t;
struct Hash { size_t operator()(U x) const { uint64_t z=(uint64_t)x ^ ((uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL);z^=z>>30;z*=0xbf58476d1ce4e5b9ULL;z^=z>>27;z*=0x94d049bb133111ebULL;return z^(z>>31); }};
using Graph=vector<vector<int>>;
struct Shape{int cherries;array<array<int,2>,14> ops;};
vector<Shape> shapes;
void add(Graph&g,int a,int b){g[a].push_back(b);g[b].push_back(a);}
void del(Graph&g,int a,int b){g[a].erase(find(g[a].begin(),g[a].end(),b));g[b].erase(find(g[b].begin(),g[b].end(),a));}
string rootcode(const Graph&g,int a,int p){vector<string> s;for(int b:g[a])if(b!=p)s.push_back(rootcode(g,b,a));sort(s.begin(),s.end());string z="(";for(auto&x:s)z+=x;return z+")";}
string code(const Graph&g){string z=rootcode(g,0,-1);for(int a=1;a<(int)g.size();a++)z=min(z,rootcode(g,a,-1));return z;}
int compile_tree(const Graph&g,int a,int p,vector<int>&idx,Shape&s,int&next){if(g[a].size()==1){assert(idx[a]>=0);return idx[a];}vector<int> child;for(int b:g[a])if(b!=p)child.push_back(compile_tree(g,b,a,idx,s,next));assert(child.size()==2);int r=next++;s.ops[r-16]={child[0],child[1]};return r;}
void trees(){Graph star(4);for(int i=0;i<3;i++)add(star,i,3);vector<Graph> ts{star};for(int n=3;n<16;n++){map<string,Graph> next;for(const auto&g:ts)for(int a=0;a<(int)g.size();a++)for(int b:g[a])if(a<b){Graph h=g;int i=h.size();h.resize(i+2);del(h,a,b);add(h,a,i);add(h,b,i);add(h,i,i+1);next.emplace(code(h),h);}ts.clear();for(auto&[s,g]:next)ts.push_back(g);}
 for(const Graph&g:ts){Shape s{};vector<int> idx(g.size(),-1);int j=0;for(int a=0;a<(int)g.size();a++)if(g[a].size()==3){vector<int> ls;for(int b:g[a])if(g[b].size()==1)ls.push_back(b);if(ls.size()==2){idx[ls[0]]=j++;idx[ls[1]]=j++;}}s.cherries=j/2;for(int a=0;a<(int)g.size();a++)if(g[a].size()==1&&idx[a]<0)idx[a]=j++;assert(j==16);int root=find(idx.begin(),idx.end(),0)-idx.begin();int next=16;int r=compile_tree(g,g[root][0],root,idx,s,next);assert(next==30&&r==29);shapes.push_back(s);}
}
struct Matching{array<uint8_t,16> label;};
vector<Matching> ms[9];
void match(int rem,array<int,16>&partner,array<uint8_t,16>&label,int n){if(!rem){int c=0;while(c<8&&(partner[2*c]==2*c+1||partner[2*c]<partner[2*c+1]))c++;for(int i=2;i<=c;i++)ms[i].push_back({label});return;}int a=__builtin_ctz(rem),rest=rem^(1<<a);for(int b=rest;b;b&=b-1){int j=__builtin_ctz(b);partner[a]=j;partner[j]=a;label[a]=label[j]=1<<n;match(rest^(1<<j),partner,label,n+1);}}
U exclude3[256],exclude4[256],exclude5[256];U full3,full4,full5;
void init(){vector<int> c3,c4,c5;for(int s=0;s<256;s++){int k=__builtin_popcount(s);if(k==3)c3.push_back(s);if(k==4)c4.push_back(s);if(k==5)c5.push_back(s);}assert(c3.size()==56&&c4.size()==70&&c5.size()==56);full3=(U(1)<<56)-1;full4=(U(1)<<70)-1;full5=(U(1)<<56)-1;for(int r=0;r<256;r++){for(int i=0;i<56;i++)if(!(r&c3[i]))exclude3[r]|=U(1)<<i;for(int i=0;i<70;i++)if(!(r&c4[i]))exclude4[r]|=U(1)<<i;for(int i=0;i<56;i++)if(!(r&c5[i]))exclude5[r]|=U(1)<<i;}}
U pack(uint8_t *r,int n){sort(r,r+n);U f=0;for(int i=0;i<n;i++)if(i==0||r[i]!=r[i-1])f=(f<<8)|r[i];return f;}
vector<int> unpack(U f){vector<int> r;for(;f;f>>=8)r.push_back((int)(f&255));return r;}
bool hard(U f,int k){U u=0;const U* ex=k==3?exclude3:exclude4;for(;f;f>>=8)u|=ex[(int)(f&255)];return u==(k==3?full3:full4);}
// Check exact multiset of dual rows, each occurrence weight 1/den, loads <=den.
// Sort by popcount; use a fixed order so every nonnegative integer vector is explored.
uint64_t dualnodes=0;
bool dualrec(const vector<int>&r,int i,int left,int den,array<int,8>&loads){++dualnodes;if(!left)return true;int rem=0;for(int a:loads)rem+=den-a;if(rem<2*left)return false;for(int j=i;j<(int)r.size();j++){int m=r[j],lim=left;for(int v=m;v;v&=v-1)lim=min(lim,den-loads[__builtin_ctz(v)]);if(!lim)continue;for(int v=m;v;v&=v-1)loads[__builtin_ctz(v)]++;if(dualrec(r,j,left-1,den,loads))return true;for(int v=m;v;v&=v-1)loads[__builtin_ctz(v)]--; }return false;}
bool dual(U f,int den,int target){auto r=unpack(f);sort(r.begin(),r.end(),[](int a,int b){int x=__builtin_popcount(a),y=__builtin_popcount(b);return x==y?a<b:x<y;});array<int,8> loads{};return dualrec(r,0,target,den,loads);}
// Exact minimal-hard incidence enumeration with memoized deletion.
struct Worker{
 int k;unordered_set<U,Hash> seen,minima;uint64_t rawhard=0;Worker(int a):k(a){}
 void visit(U f){
  if(!seen.insert(f).second)return;
  int rows[16],n=0;for(U u=f;u;u>>=8)rows[n++]=u&255;
  const U* ex=k==3?exclude3:exclude4;U full=k==3?full3:full4;
  U prefix[16]={},suffix[16]={};for(int i=0;i<n;i++)prefix[i+1]=prefix[i]|ex[rows[i]];
  for(int i=n-1;i>=0;i--)suffix[i]=suffix[i+1]|ex[rows[i]];
  auto remove=[&](int j){U mask=(U(1)<<(8*j))-1;U g=(f&mask)|((f>>(8*(j+1)))<<(8*j));if((prefix[j]|suffix[j+1])==full){visit(g);return true;}return false;};
  // Every minimal hard family is an antichain. Retain all raw rows, but if
  // comparable rows coexist, any minimal hard subfamily omits at least one.
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if((rows[i]&rows[j])==rows[j]){remove(i);remove(j);return;}
  bool minimal=true;for(int j=0;j<n;j++)if(remove(j))minimal=false;
  if(minimal)minima.insert(f);
 }
};
int main(int argc,char**argv){init();{uint8_t r[]={3,5,14,22,56,88,96};U f=pack(r,7);assert(hard(f,3)&&!dual(f,2,6)&&dual(f,4,11));}trees();array<int,16> partner{};array<uint8_t,16> label{};match((1<<16)-1,partner,label,0);assert(shapes.size()==552);cout<<"shapes "<<shapes.size()<<"\n";for(int c=2;c<=8;c++)cout<<"cherries "<<c<<" matchings "<<ms[c].size()<<"\n";cout.flush();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):shapes.size();assert(lo>=0&&hi<=(int)shapes.size()&&lo<hi);int batch=argc>3?atoi(argv[3]):10;
 for(int l=lo;l<hi;l+=batch){int h=min(hi,l+batch);Worker w3(3),w4(4);uint64_t enumerated=0;for(int s=l;s<h;s++){const Shape& sh=shapes[s];const auto& matchings=ms[sh.cherries];enumerated+=matchings.size();unordered_set<U,Hash> raw3,raw4;for(const auto& ma:matchings){uint8_t vals[30],rows[13];copy(ma.label.begin(),ma.label.end(),vals);U ex3=0,ex4=0,ex5=0;int n=0;for(int q=0;q<13;q++){auto op=sh.ops[q];uint8_t r=vals[op[0]]^vals[op[1]];vals[16+q]=r;if(r&&(r&(r-1))){rows[n++]=r;ex3|=exclude3[r];ex4|=exclude4[r];ex5|=exclude5[r];}}
 assert(ex5!=full5);if(ex3!=full3)continue;U f=pack(rows,n);raw3.insert(f);if(ex4==full4)raw4.insert(f);}
 w3.rawhard+=raw3.size();w4.rawhard+=raw4.size();for(U f:raw3)w3.visit(f);for(U f:raw4)w4.visit(f);}
 uint64_t d3a=0,d3b=0,d3bad=0,d4a=0,d4b=0,d4c=0,d4bad=0;set<vector<int>> failures3,failures4;
 for(U f:w3.minima){if(dual(f,2,6))d3a++;else if(dual(f,4,11))d3b++;else{d3bad++;if(failures3.size()<20)failures3.insert(unpack(f));}}
 for(U f:w4.minima){if(dual(f,2,8))d4a++;else if(dual(f,3,11))d4b++;else if(dual(f,4,15)||dual(f,6,22))d4c++;else{d4bad++;if(failures4.size()<20)failures4.insert(unpack(f));}}
 cout<<l<<".."<<h<<" enumerated="<<enumerated<<" hard3="<<w3.rawhard<<" seen3="<<w3.seen.size()<<" min3="<<w3.minima.size()<<" dual3="<<d3a<<","<<d3b<<","<<d3bad<<" hard4="<<w4.rawhard<<" seen4="<<w4.seen.size()<<" min4="<<w4.minima.size()<<" dual4="<<d4a<<","<<d4b<<","<<d4c<<","<<d4bad<<" nodes="<<dualnodes<<"\n";
 for(const auto& f:failures3){cout<<"FAIL3";for(int a:f)cout<<" "<<a;cout<<"\n";}for(const auto& f:failures4){cout<<"FAIL4";for(int a:f)cout<<" "<<a;cout<<"\n";}cout.flush();assert(d3bad==0&&d4bad==0);dualnodes=0;
 }cout<<"PASS\n";return 0;
}
