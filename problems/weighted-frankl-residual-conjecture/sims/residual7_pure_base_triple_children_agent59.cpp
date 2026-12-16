// Residual d=7: arbitrary maximal singleton children with three-point
// prerequisites over a pure-equivalence base. Exact local I, II and IV.
// See seven-pure-base-triple-children-agent59.md. Coefficients scaled by 60.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;using W=__uint128_t;
int pc(unsigned x){return __builtin_popcount(x);}int sb(W x){uint64_t y=x;return y?__builtin_ctzll(y):64+__builtin_ctzll(uint64_t(x>>64));}W bit(int i){return W(1)<<i;}
struct Minimum{
 vector<int> masks;int idx[256],co[128],best=0;uint64_t nodes=0;W bestF=0;vector<int> neg;
 void go(size_t i,W F,int score,int rem){++nodes;if(score+rem>=best)return;if(i==neg.size()){assert(rem==0);best=score;bestF=F;return;}int x=neg[i],c=co[x];W b=bit(x);if(F&b){go(i+1,F,score,rem);return;}W add=b;for(W m=F;m;m&=m-1){int y=idx[masks[x]&masks[sb(m)]];assert(y>=0);add|=bit(y);}add&=~F;int change=0,del=0;for(W m=add;m;m&=m-1){int y=sb(m);change+=co[y];if(co[y]<0)del+=co[y];}go(i+1,F|add,score+change,rem-del);go(i+1,F,score,rem-c);}
 int solve(vector<int> const& mandatory){W M=0;for(int x:mandatory){assert(idx[x]>=0);M|=bit(idx[x]);}int score=0,rem=0;for(W m=M;m;m&=m-1)score+=co[sb(m)];for(int i=0;i<int(masks.size());i++)if(!(M&bit(i))&&co[i]<0){neg.push_back(i);rem+=co[i];}reverse(neg.begin(),neg.end());if(score<0){best=score;bestF=M;}go(0,M,score,rem);return best;}
};
struct Block{int b,k,mask;};struct Type{int mask;bool active;int a;};
int N,b,t,mode;uint64_t nodes=0,states=0,fails=0,printed=0,patterns=0;int mn=0;
vector<Block> blocks;vector<Type> types;vector<int> ts;vector<vector<int>> maps;
constexpr int scale=60;
void examine(){
 vector<int> tmp;for(auto const& p:maps){tmp.clear();for(int x:ts)tmp.push_back(p[x]);sort(tmp.begin(),tmp.end());if(tmp<ts)return;}
 vector<int> mandatory={0};for(auto q:blocks)if(q.b==q.k)mandatory.push_back(q.mask);for(int i=0;i<t;i++)if(types[ts[i]].active)mandatory.push_back(types[ts[i]].mask|(1<<(b+i)));
 vector<int> masks;int idx[256];fill(idx,idx+256,-1);for(int x=0;x<(1<<N);x++){bool ok=true;for(auto q:blocks)if((x&q.mask)&&(q.b!=q.k||(x&q.mask)!=q.mask))ok=false;for(int i=0;i<t;i++)if(x>>(b+i)&1){auto c=types[ts[i]];if(!c.active||(x&c.mask)!=c.mask)ok=false;}if(ok){idx[x]=masks.size();masks.push_back(x);}}assert(masks.size()<=128);
 int coeff[3][8]{};for(int a=0;a<3;a++){for(auto q:blocks)for(int j=0;j<b;j++)if(q.mask>>j&1)coeff[a][j]=(a==0?(q.b==1?80:48):(q.b==1?scale:scale/q.b));for(int j=b;j<N;j++)coeff[a][j]=(a==0?80:scale);}
 auto run=[&](int chosen){Minimum v;v.masks=masks;copy(idx,idx+256,v.idx);for(int j=0;j<int(v.masks.size());j++){int x=v.masks[j];auto dir=[&](int p,int mask){int k=mask&~types[ts[p]].mask,z=0;for(int i=0;i<N;i++)if(k>>i&1){int c=coeff[types[ts[p]].a-1][i];if(i>=b&&i-b!=p&&types[ts[p]].a==1&&types[ts[i-b]].a==1&&types[ts[p]].mask!=types[ts[i-b]].mask)c=144;z+=c*(1-2*(x>>i&1));}return z;};int z=0;if(mode==0)z=dir(chosen,(1<<N)-1);else if(mode==1){for(int p=0;p<t;p++)if(!(x>>(b+p)&1))z+=dir(p,((1<<N)-1)^(1<<(b+p)));}else{if(!(x>>b&1))z+=dir(0,(1<<b)-1);if(!(x>>chosen&1))z+=320*(1-2*(x>>b&1));}v.co[j]=z;}
 int z=v.solve(mandatory);nodes+=v.nodes;states++;mn=min(mn,z);if(z<0){fails++;if(printed++<10){cout<<"FAIL mode="<<mode<<" t="<<t<<" p="<<chosen<<" z="<<z<<" blocks=";for(auto a:blocks)cout<<a.b<<":"<<a.k<<":"<<a.mask<<",";cout<<" children=";for(int a:ts)cout<<types[a].mask<<":"<<types[a].active<<":"<<types[a].a<<",";cout<<" F=";for(W m=v.bestF;m;m&=m-1)cout<<v.masks[sb(m)]<<",";cout<<endl;}}};
 if(mode==0){for(int p=0;p<t;p++)if(!p||ts[p]!=ts[p-1])run(p);}else if(mode==1)run(-1);else for(int u=0;u<b;u++)run(u);
}
void gen(int i,int low){if(i==t){examine();return;}for(int k=low;k<int(types.size());k++){ts.push_back(k);gen(i+1,k);ts.pop_back();}}
void rootdone(){
 if(mode==2&&int(blocks.size())==b&&all_of(blocks.begin(),blocks.end(),[](auto q){return q.b==1;}))return; // previously proved all singleton
 ++patterns;types.clear();maps.clear();int z=blocks.size();vector<array<int,3>> idx(1<<z,array<int,3>{-1,-1,-1});int part[3][4]={{0,0,0,1},{0,1,1,0},{0,3,0,0}};for(int s=0;s<(1<<z);s++){int g=0,m=0,ct[6]{};bool all=true;for(int i=0;i<z;i++)if(s>>i&1){g+=blocks[i].b;ct[blocks[i].b]++;m|=blocks[i].mask;all&=blocks[i].b==blocks[i].k;}if(g<=3)for(int a=0;a<3;a++){bool ok=true;for(int k=1;k<=3;k++)if(ct[k]>part[a][k])ok=false;if(ok){idx[s][a]=types.size();types.push_back({m,g==3&&all,a+1});}}}
 vector<int> p(z);iota(p.begin(),p.end(),0);do{bool ok=true;for(int i=0;i<z;i++)if(blocks[i].b!=blocks[p[i]].b||blocks[i].k!=blocks[p[i]].k)ok=false;if(!ok)continue;vector<int> mp(types.size());for(int s=0;s<(1<<z);s++)for(int a=0;a<3;a++)if(idx[s][a]>=0){int x=0;for(int i=0;i<z;i++)if(s>>i&1)x|=1<<p[i];assert(idx[x][a]>=0);mp[idx[s][a]]=idx[x][a];}maps.push_back(mp);}while(next_permutation(p.begin(),p.end()));gen(0,0);
}
void rootgen(int left,int index,int pos){if(!left){rootdone();return;}for(int g=1;g<=5;g++)for(int k=1;k<=min(g,left);k++){int ix=5*g+k;if(ix<index)continue;blocks.push_back({g,k,((1<<k)-1)<<pos});rootgen(left-k,ix,pos+k);blocks.pop_back();}}
int main(){
 const array<uint64_t,7> expected0={4960,13227,18426,14874,6275,1204,84};
 const array<uint64_t,7> expected1={19456,24041,21086,11986,3872,642,45};
 uint64_t allStates=0,allNodes=0;
 for(mode=0;mode<3;mode++)for(t=(mode==1?2:1);t<=(mode==0?7:mode==1?8:1);t++){
  N=mode==0?7:8;b=N-t;nodes=states=fails=printed=patterns=0;mn=0;rootgen(b,0,0);
  uint64_t expected=mode==0?expected0[t-1]:mode==1?expected1[t-2]:77721;
  cout<<"mode="<<mode<<" t="<<t<<" patterns="<<patterns<<" states="<<states<<" min="<<mn<<" fails="<<fails<<" nodes="<<nodes<<endl;
  assert(states==expected&&fails==0&&mn==0);allStates+=states;allNodes+=nodes;
 }
 cout<<"PASS states="<<allStates<<" recursion nodes="<<allNodes<<endl;
}
