// Exact two-disjoint-pair high response quotient, 32 elements.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <set>
#include <numeric>
#include <algorithm>
using namespace std; using R=array<int,4>;using U=uint32_t;constexpr U FULL=~U(0);
const R G[4]={{1,0,1,0},{1,1,0,0},{0,0,1,1},{2,0,0,0}};
const array<array<int,2>,6> ep={{{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}};
R decoded[32];int enc[256],neg[32];U low[4],fm[12],base;vector<R> types,gs;vector<int> ps;
int ix(R x){return x[0]+4*x[1]+16*x[2]+64*x[3];}int mass(R g){return accumulate(g.begin(),g.end(),0);}
R add(R x,R y){for(int i=0;i<4;i++)x[i]=(x[i]+y[i])&3;return x;}R sub(R x,R y){for(int i=0;i<4;i++)x[i]=(x[i]-y[i])&3;return x;}
int pop(U m){return __builtin_popcount(m);}
U shift(U a,int k){int x=k&3;if(x)a=((a&low[x])<<x)|((a&~low[x])>>(4-x));if(k&4)a=((a&0x0f0f0f0fU)<<4)|((a&0xf0f0f0f0U)>>4);if(k&8)a=((a&0x00ff00ffU)<<8)|((a&0xff00ff00U)>>8);if(k&16)a=(a<<16)|(a>>16);return a;}
U canon(U a){U b=a;for(U s=a;s;s&=s-1)b=min(b,shift(a,neg[__builtin_ctz(s)]));return b;}
U conv(U a,U b){U c=0;for(;b;b&=b-1){c|=shift(a,__builtin_ctz(b));if(c==FULL)break;}return c;}
U group(R g,int p){U a=0;R o{};bool first=true;for(int x=0;x<=g[0];x++)for(int y=0;y<=g[1];y++)for(int z=0;z<=g[2];z++)for(int w=0;w<=g[3];w++)if((x+y+z+w)%2==p){R q{x,y,z,w};if(first){o=q;first=false;}int k=enc[ix(sub(q,o))];assert(k>=0);a|=U(1)<<k;}assert(a);return canon(a);}
bool allowed(U a){if(a==FULL)return false;for(int k:{2,16,18})if(shift(a,k)==a)return false;return true;}
void init(){fill(enc,enc+256,-1);for(int k=0;k<32;k++){int c[]={k&3,(k>>2)&1,(k>>3)&1,k>>4};R q{};for(int j=0;j<4;j++)for(int i=0;i<4;i++)q[i]=(q[i]+c[j]*G[j][i])&3;decoded[k]=q;for(int a:{0,2})for(int b:{0,2}){int i=ix(add(q,{a,a,b,b}));assert(enc[i]==-1);enc[i]=k;}neg[k]=((-c[0])&3)+4*c[1]+8*c[2]+16*c[3];}for(int x=0;x<4;x++)for(int k=0;k<32;k++)if((k&3)+x<4)low[x]|=U(1)<<k;
 for(int x=0;x<32;x++)for(int y=0;y<32;y++)assert(shift(U(1)<<x,y)==(U(1)<<enc[ix(add(decoded[x],decoded[y]))]));
 for(int j=0;j<6;j++){R g{};g[ep[j][0]]=g[ep[j][1]]=1;for(int p=0;p<2;p++)fm[2*j+p]=group(g,p);}base=canon(conv(fm[0],fm[10]));assert(pop(base)==4);
 for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)for(int w=0;w<=2;w++){R g{x,y,z,w};if(mass(g)>=3)types.push_back(g);}
}
struct F{U m;R g;int p;};
void bounds(){vector<F> fs;for(R g:types)for(int p=0;p<2;p++)fs.push_back({group(g,p),g,p});for(int j=0;j<6;j++){R g{};g[ep[j][0]]=g[ep[j][1]]=1;for(int p=0;p<2;p++)fs.push_back({fm[2*j+p],g,p});}
 using K=pair<U,bool>;map<K,int> seen;vector<K> q{{base,0}};seen[q[0]]=0;struct E{int dst;F f;};vector<vector<E>> ed;int loops=0;for(size_t i=0;i<q.size();i++){auto [s,lg]=q[i];ed.push_back({});for(auto f:fs){bool L=lg||mass(f.g)>=3;U t=canon(conv(s,f.m));if(!allowed(t))continue;K key{t,L};auto[it,ins]=seen.emplace(key,q.size());if(ins)q.push_back(key);ed[i].push_back({it->second,f});if(it->second==(int)i){assert(mass(f.g)==2);loops++;}else assert(pop(t)>pop(s));}}
 vector<int> ord(q.size());iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return pop(q[i].first)<pop(q[j].first);});vector<array<int,7>> mx(q.size());for(auto& x:mx)x.fill(-10000);mx[0].fill(0);for(int i:ord)for(auto e:ed[i]){if(i==e.dst)continue;auto g=e.f.g;bool L=mass(g)>=3;array<int,7>w{1,L,L?mass(g):0,L?g[0]:0,L?g[1]:0,L?g[2]:0,L?g[3]:0};for(int j=0;j<7;j++)mx[e.dst][j]=max(mx[e.dst][j],mx[i][j]+w[j]);}array<int,7>b{};int n=0;for(size_t i=0;i<q.size();i++)if(q[i].second){n++;for(int j=0;j<7;j++)b[j]=max(b[j],mx[i][j]);}assert(q.size()==22&&n==13&&loops==44);assert((b==array<int,7>{3,3,9,6,6,6,6}));cout<<"states "<<q.size()<<" large "<<n<<" loops "<<loops<<" bounds ";for(int x:b)cout<<x<<",";cout<<"\n";
}
R deg;array<int,12> mul{};long long ng,ne,nvalid;
int cut(int s){int c=((s&1)^((s>>1)&1))+(((s>>2)&1)^((s>>3)&1));for(int j=0;j<6;j++)if((s>>ep[j][0]&1)^(s>>ep[j][1]&1))c+=mul[2*j]+mul[2*j+1];for(R g:gs){int a=0;for(int j=0;j<4;j++)if(s>>j&1)a+=g[j];c+=min(a,mass(g)-a);}return c;}
R actUpper(){R a{1,1,1,1};for(int j=1;j<5;j++)if(mul[2*j]){a[ep[j][0]]++;a[ep[j][1]]++;}for(R g:gs)for(int j=0;j<4;j++)a[j]+=g[j];return a;}
bool geo(){for(int j=0;j<4;j++)if(deg[j]<3||deg[j]%2==0)return false;for(int s=1;s<8;s++)if(cut(s)<3)return false;auto a=actUpper();return *min_element(a.begin(),a.end())>=3;}
void record(){
    ++nvalid;assert((actUpper()==R{3,3,3,3}));
    // Normalize by the eight permutations preserving the two pairs.
    bool ok=false;
    for(int sw=0;sw<2;sw++)for(int x=0;x<2;x++)for(int y=0;y<2;y++){
        int p[4]={2*sw+x,2*sw+(1-x),2*(1-sw)+y,2*(1-sw)+(1-y)};
        vector<pair<R,int>> v;for(size_t i=0;i<gs.size();i++){
            R g{};for(int j=0;j<4;j++)g[j]=gs[i][p[j]];v.push_back({g,ps[i]});}
        sort(v.begin(),v.end());
        array<int,12> m{};for(int j=0;j<6;j++){
            int a=p[ep[j][0]],b=p[ep[j][1]];if(a>b)swap(a,b);
            for(int k=0;k<6;k++)if(ep[k]==array<int,2>{a,b}){m[2*j]=mul[2*k];m[2*j+1]=mul[2*k+1];}
        }
        if(any_of(m.begin(),m.end(),[](int k){return k>5;}))assert(false);
        if(m[0]%2||m[10]%2)continue;
        int extras=m[0]+m[10];m[0]=m[10]=0;
        array<int,12> z{},cross{};cross[2]=cross[4]=1;
        if(m==z&&extras>=2&&v==vector<pair<R,int>>{{R{0,2,0,2},1},{R{2,0,2,0},1}})ok=true;
        if(m==cross&&v==vector<pair<R,int>>{{R{0,2,1,1},0}})ok=true;
        if(m==z&&v==vector<pair<R,int>>{{R{0,2,1,1},0},{R{2,0,1,1},0}})ok=true;
        if(m==z&&v==vector<pair<R,int>>{{R{1,1,1,1},1},{R{1,1,1,1},1}})ok=true;
    }
    assert(ok);
}
void edges(U m,int j){if(j==12){ne++;if(geo())record();return;}int a=ep[j/2][0],b=ep[j/2][1];U t=m;for(int k=0;k<=5;k++){mul[j]=k;deg[a]+=k;deg[b]+=k;edges(t,j+1);deg[a]-=k;deg[b]-=k;t=canon(conv(t,fm[j]));if(!allowed(t))break;}mul[j]=0;}
void rec(U m,int rem,int start){if(!gs.empty()&&rem%2==0){ng++;edges(m,0);}for(int i=start;i<(int)types.size();i++){R g=types[i];if(mass(g)>rem)continue;for(int p=0;p<2;p++){U t=canon(conv(m,group(g,p)));if(!allowed(t))continue;for(int j=0;j<4;j++)deg[j]+=g[j];gs.push_back(g);ps.push_back(p);rec(t,rem-mass(g),i);ps.pop_back();gs.pop_back();for(int j=0;j<4;j++)deg[j]-=g[j];}}}
int main(int argc,char**argv){init();bounds();deg={1,1,1,1};rec(base,8,0);cout<<"groups "<<ng<<" leaves "<<ne<<" valid "<<nvalid<<"\n";assert(ng==291&&ne==42444&&nvalid==79);cout<<"PASS\n";}
