// Exact horizontal residue multiset filter for arbitrary sign-symmetric signed collections.
// A scaled tile has zero signed difference and first-row moment in every residue.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;using U=uint64_t;
const int vplus[3][4]={{2,4,6,8},{2,3,8,9},{0,5,8,13}};
const int vminus[3][4]={{0,1,9,10},{0,4,7,11},{4,6,7,9}};
const int D[3]={10,11,13};
int q,H,n;struct Col{I code;int parity;array<int,31> v{},m{},b{};};vector<Col>C;
int mod(int x,int q){int r=x%q;return r<0?r+q:r;}
void init(){int base=4*H+1;for(int t=0;t<3;t++)for(int a=0;a<q;a++){
 Col c{};c.parity=t==0;int b=-a-D[t]-1;for(int track=0;track<2;track++)for(int s:(track?vminus[t]:vplus[t])){int sg=track?-1:1;int x=a+s,y=b+s,rx=mod(x,q),ry=mod(y,q);c.v[rx]+=sg;c.v[ry]-=sg;c.m[rx]+=sg;c.m[ry]+=sg;c.b[rx]-=sg*((x-rx)/q);c.b[ry]+=sg*((y-ry)/q);}
 assert(c.v[(q-1)/2]==0);I w=1;for(int j=0;j<q/2;j++){assert(c.v[j]==-c.v[q-1-j]&&abs(c.v[j])<=2);c.code+=I(c.v[j])*w;w*=base;}C.push_back(c);}}
bool mod2(const vector<int>&ix){int h=ix.size();array<U,32> basis{};for(int j=0;j<q;j++){U row=0;int b=0;for(int k=0;k<h;k++){row|=U(C[ix[k]].m[j]&1)<<k;b+=C[ix[k]].b[j];}row|=U(b&1)<<h;while(row){int p=__builtin_ctzll(row);if(p==h)return false;if(basis[p])row^=basis[p];else{basis[p]=row;break;}}}return true;}
struct Word{I key;U ix;};
template<class F> void gen(int k,int size,int lo,I sum,int p,U ix,F&f){if(k==size){f(sum,p,ix);return;}for(int i=lo;i<n;i++)gen(k+1,size,i,sum+C[i].code,p^C[i].parity,ix|(U(i)<<(7*k)),f);}
int main(int argc,char**argv){q=argc>1?atoi(argv[1]):23;H=argc>2?atoi(argv[2]):9;assert((q&1)&&q<=31&&H<=10);n=3*q;init();int lo=argc>3?atoi(argv[3]):1;for(int h=lo;h<=H;h++){int l=h/2,r=h-l;vector<Word> words;auto add=[&](I s,int p,U ix){words.push_back({2*s+p,ix});};gen(0,l,0,0,0,0,add);sort(words.begin(),words.end(),[](auto&a,auto&b){return a.key<b.key;});U hits=0,passed=0;auto match=[&](I s,int p,U ix){I key=-2*s+1-p;auto it=lower_bound(words.begin(),words.end(),key,[](const Word&a,I x){return a.key<x;});for(;it!=words.end()&&it->key==key;it++){if(l&&r&&int((it->ix>>(7*(l-1)))&127)>int(ix&127))continue;hits++;vector<int> J;for(int j=0;j<l;j++)J.push_back((it->ix>>(7*j))&127);for(int j=0;j<r;j++)J.push_back((ix>>(7*j))&127);for(int j=0;j<q;j++){int z=0;for(int k:J)z+=C[k].v[j];assert(z==0);}if(mod2(J)){passed++;cout<<"RECORD "<<h;for(int k:J)cout<<" "<<k;cout<<"\n";}}};gen(0,r,0,0,0,0,match);cout<<"DONE q="<<q<<" h="<<h<<" cyclic="<<hits<<" mod2="<<passed<<endl;}}
