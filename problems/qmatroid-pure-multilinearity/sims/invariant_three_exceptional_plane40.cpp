#include <bits/stdc++.h>
using namespace std;
using Key=uint32_t;
uint16_t kr[65536],kl[65536];int rk[65536];const int z=0x21,Id=0x8421;
int mul(int a,int v){int x=0;for(int i=0;i<4;i++)if(v>>i&1)x^=(a>>(4*i))&15;return x;}
int mm(int a,int b){int x=0;for(int i=0;i<4;i++)x|=mul(a,(b>>(4*i))&15)<<(4*i);return x;}
int trans(int a){int b=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)b|=1<<(4*j+i);return b;}
int red(int a){return min(a,a^z);}Key canon(int a,int b){array<int,3>s={red(a),red(b),red(a^b)};sort(s.begin(),s.end());return (Key(s[0])<<16)|s[1];}
vector<int> span(int a,int b){return {0,z,a,a^z,b,b^z,a^b,a^b^z};}
int redS(int a,const vector<int>&s){int r=a;for(int t:s)r=min(r,a^t);return r;}
Key canonS(int a,int b,const vector<int>&s){array<int,3>t={redS(a,s),redS(b,s),redS(a^b,s)};sort(t.begin(),t.end());return (Key(t[0])<<16)|t[1];}
struct coset{int v,l,r;};
int b2(int a,int d,int u,int l){int r=0;for(int i=0;i<2;i++)for(int j=0;j<2;j++){r|=((a>>(2*j+i))&1)<<(4*j+i);r|=((d>>(2*j+i))&1)<<(4*(j+2)+i+2);r|=((u>>(2*j+i))&1)<<(4*(j+2)+i);r|=((l>>(2*j+i))&1)<<(4*j+i+2);}return r;}
int mul2(int a,int v){return ((v&1)?a&3:0)^((v&2)?a>>2:0);}
int inv2(int a){for(int b=1;b<16;b++)if(mul2(a,b&3)==1&&mul2(a,b>>2)==2)return b;return 0;}
int main(){for(int a=0;a<65536;a++){for(int x=1;x<16;x++){if(mul(a,x)==0)kr[a]|=1<<x;if(mul(trans(a),x)==0)kl[a]|=1<<x;}rk[a]=4-__builtin_ctz((unsigned)(__builtin_popcount(kr[a])+1));}
vector<int> c;for(int a=1;a<65536;a++){int b=a^z;if(a>b||rk[a]!=3||rk[b]!=3)continue;if((kr[a]&kr[b])||(kr[a]&kr[z])||(kr[b]&kr[z])||(kl[a]&kl[b])||(kl[a]&kl[z])||(kl[b]&kl[z]))continue;c.push_back(a);}
set<Key> todo;for(int a:c)for(int b:c){if(b<=a)continue;int d=red(a^b);if(d<=b||rk[d]!=3||rk[d^z]!=3)continue;int l=kl[z],r=kr[z];bool ok=true;for(int t:{a,a^z,b,b^z,d,d^z}){if((l&kl[t])||(r&kr[t])){ok=false;break;}l|=kl[t];r|=kr[t];}if(ok)todo.insert(canon(a,b));}
cerr<<"subspaces "<<todo.size()<<"\n";
vector<pair<int,int>> gens,group;for(int i=0;i<2;i++)for(int j=0;j<2;j++)if(i!=j){int a=Id^(1<<(4*j+i));gens.push_back({a,a});gens.push_back({Id^(1<<(4*(j+2)+(i+2))),Id});gens.push_back({Id,Id^(1<<(4*(j+2)+(i+2)))});}for(int i=0;i<2;i++)for(int j=2;j<4;j++){gens.push_back({Id^(1<<(4*j+i)),Id});gens.push_back({Id,Id^(1<<(4*i+j))});}for(auto [l,r]:gens)assert(mm(mm(l,z),r)==z);
vector<int>gl;for(int a=1;a<16;a++)if(inv2(a))gl.push_back(a);for(int a:gl)for(int d:gl)for(int e:gl)for(int u=0;u<16;u++)for(int l=0;l<16;l++)group.push_back({b2(a,d,u,0),b2(inv2(a),e,0,l)});assert(group.size()==55296);
int orbit=0;long long total_ext=0,total_class=0;array<long long,4>totbyrank{},clbyrank{};
while(todo.size()){Key a=*todo.begin();todo.erase(a);vector<Key>q={a};for(size_t i=0;i<q.size();i++){int x=q[i]>>16,y=q[i]&65535;for(auto [l,r]:gens){Key b=canon(mm(mm(l,x),r),mm(mm(l,y),r));if(todo.erase(b))q.push_back(b);}}
int x=a>>16,y=a&65535;auto s=span(x,y);int l=0,r=0;for(int t:s)if(t){l|=kl[t];r|=kr[t];}vector<coset> cs;vector<int> lookup(65536,-1);for(int v=1;v<65536;v++){if(redS(v,s)!=v)continue;int ll=l,rr=r;bool ok=true;for(int t:s){int w=v^t;if(rk[w]<2||(ll&kl[w])||(rr&kr[w])){ok=false;break;}ll|=kl[w];rr|=kr[w];}if(ok){for(int t:s)lookup[v^t]=cs.size();cs.push_back({v,ll^l,rr^r});}}
set<Key> ex;for(size_t i=0;i<cs.size();i++)for(size_t j=i+1;j<cs.size();j++){auto u=cs[i],v=cs[j];if((u.l&v.l)||(u.r&v.r))continue;int k=lookup[u.v^v.v];if(k<0||k<=int(j))continue;auto w=cs[k];if((w.l&(u.l|v.l))||(w.r&(u.r|v.r)))continue;ex.insert(canonS(u.v,v.v,s));}
vector<pair<int,int>>stab;for(auto [L,R]:group)if(canon(mm(mm(L,x),R),mm(mm(L,y),R))==a)stab.push_back({L,R});assert(stab.size()*q.size()==group.size());
int ecount=ex.size(),clcount=0;array<int,4>byrank{},cbr{};while(!ex.empty()){Key v=*ex.begin();int u=v>>16,w=v&65535;int n2=0;for(int t:s)for(int a0:{0,u,w,u^w})n2+=rk[t^a0]==2;assert(n2>=1&&n2<=3);set<Key>oe;for(auto[L,R]:stab)oe.insert(canonS(mm(mm(L,u),R),mm(mm(L,w),R),s));for(Key k:oe)assert(ex.erase(k)==1);byrank[n2]+=oe.size();cbr[n2]++;clcount++;cout<<"class "<<orbit+1<<" "<<clcount<<" "<<hex<<z<<" "<<x<<" "<<y<<" "<<u<<" "<<w<<dec<<" n2 "<<n2<<" size "<<oe.size()<<"\n";}
cout<<"orbit "<<++orbit<<" size "<<q.size()<<" cosets "<<cs.size()<<" ext "<<ecount<<" classes "<<clcount<<" rank2 counts "<<byrank[1]<<","<<byrank[2]<<","<<byrank[3]<<" class counts "<<cbr[1]<<","<<cbr[2]<<","<<cbr[3]<<"\n";total_ext+=ecount;total_class+=clcount;for(int i=1;i<=3;i++){totbyrank[i]+=byrank[i];clbyrank[i]+=cbr[i];}}
cerr<<"total orbits "<<orbit<<" total_ext "<<total_ext<<" total classes "<<total_class<<" ext by rank2 "<<totbyrank[1]<<","<<totbyrank[2]<<","<<totbyrank[3]<<" classes by rank2 "<<clbyrank[1]<<","<<clbyrank[2]<<","<<clbyrank[3]<<"\n";
assert(orbit==14&&total_ext==1971&&total_class==1394&&clbyrank[1]==1327&&clbyrank[2]==67&&clbyrank[3]==0);
}
