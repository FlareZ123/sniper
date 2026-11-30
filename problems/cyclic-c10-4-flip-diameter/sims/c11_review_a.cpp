// Independent flip traversal and full diametral-pair classification for C(11,4).
// g++ -O3 -std=c++17 c11_review_a.cpp -o c11_review_a && ./c11_review_a
// Requires compiler support for unsigned 128-bit integers. Do not define NDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Tri=array<int,3>;
struct Hash{size_t operator()(Mask x)const{uint64_t a=x,b=x>>64;return hash<uint64_t>{}(a)^(hash<uint64_t>{}(b)*0x9e3779b97f4a7c15ULL);}};
int pc(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int bit(Mask x){auto a=(uint64_t)x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
Mask parse(const char*s){Mask x=0;while(*s)x=x*10+(*s++-'0');return x;}
string dec(Mask x){string s;do{s+='0'+x%10;x/=10;}while(x);reverse(s.begin(),s.end());return s;}
bool conflict(Tri a,Tri b){array<pair<int,int>,6> v;for(int j=0;j<3;j++){v[j]={a[j],0};v[j+3]={b[j],1};}sort(v.begin(),v.end());for(int j=1;j<6;j++)if(v[j].first==v[j-1].first||v[j].second==v[j-1].second)return false;return true;}
int main(){
constexpr int n=11,k=21;
vector<Tri> ts;
for(int a=0;a<n;a++)for(int b=a+2;b<n;b++)for(int c=b+2;c<n;c++)if(c-a<n-1)ts.push_back({a,b,c});
assert(ts.size()==77);
vector<Mask> C(ts.size());Mask fan=0;
for(int i=0;i<(int)ts.size();i++){if(ts[i][0]==0)fan|=(Mask)1<<i;for(int j=0;j<(int)ts.size();j++)if(conflict(ts[i],ts[j]))C[i]|=(Mask)1<<j;}
assert(pc(fan)==k);for(Mask m=fan;m;m&=m-1)assert(!(C[bit(m)]&fan));
vector<Mask> V={fan};vector<vector<int>> G(1);unordered_map<Mask,int,Hash> id={{fan,0}};vector<int> df={0};long long edges=0;
for(size_t v=0;v<V.size();v++){
    Mask m=V[v];
    for(int i=0;i<(int)ts.size();i++)if(!(m&((Mask)1<<i))){
        Mask conf=C[i]&m;if(pc(conf)!=1)continue;
        Mask nxt=(m^conf)|((Mask)1<<i);auto [it,fresh]=id.emplace(nxt,V.size());int u=it->second;
        if(fresh){V.push_back(nxt);G.emplace_back();df.push_back(df[v]+1);}
        G[v].push_back(u);edges++;
    }
}
assert(V.size()==96426 && edges==2*392447);
cout<<"vertices "<<V.size()<<" edges "<<edges/2<<"\n";
int hist[k+1]={};
for(size_t v=0;v<V.size();v++){
    assert(df[v]==k-pc(V[v]&fan));hist[df[v]]++;
    for(int u:G[v])assert(find(G[u].begin(),G[u].end(),v)!=G[u].end());
}
cout<<"fan BFS verified; layer sizes:";for(auto h:hist)cout<<" "<<h;cout<<"\n";
for(Mask m:V)for(Mask z=m;z;z&=z-1)assert(!(C[bit(z)]&m));
Mask sm=parse("449646816182782132225"),tm=parse("139420708022620715520880");
assert(id.count(sm)&&id.count(tm));
int N=V.size(),s=id.at(sm),t=id.at(tm);
vector<int>d(N,-1),q(N);d[s]=0;q[0]=s;int end=1;
for(int p=0;p<end;p++){int v=q[p];for(int u:G[v])if(d[u]<0){d[u]=d[v]+1;q[end++]=u;}}
assert(end==N&&d[t]==30);
cout<<"source "<<dec(sm)<<" sink "<<dec(tm)<<" distance "<<d[t]<<" eccentricity "<<*max_element(d.begin(),d.end())<<"\n";
vector<array<unsigned char,n>> inc(N);
for(int v=0;v<N;v++)for(Mask m=V[v];m;m&=m-1)for(int x:ts[bit(m)])inc[v][x]++;
vector<array<int,22>> act(ts.size());
for(int i=0;i<(int)ts.size();i++)for(int r=0;r<22;r++){
    auto t=ts[i];for(int&x:t)x=(r%11+(r>=11?-x:x)+11)%11;sort(t.begin(),t.end());
    act[i][r]=find(ts.begin(),ts.end(),t)-ts.begin();assert(act[i][r]<(int)ts.size());
}
vector<array<int,22>> trans(N);vector<int> reps;
for(int i=0;i<N;i++){
    for(int r=0;r<22;r++){
        Mask m=0;for(Mask z=V[i];z;z&=z-1)m|=(Mask)1<<act[bit(z)][r];
        trans[i][r]=id.at(m);
    }
    if(i==*min_element(trans[i].begin(),trans[i].end()))reps.push_back(i);
}
cout<<"vertex orbits "<<reps.size()<<"\n";
vector<int> feasible;for(int i=0;i<N;i++)if(*max_element(inc[i].begin(),inc[i].end())<=12)feasible.push_back(i);
cout<<"sources with max incidence <=12: "<<feasible.size()<<"\n";
long long pairorbits=0;vector<pair<int,int>> far;int used=0;
for(int s:reps){
    if(*max_element(inc[s].begin(),inc[s].end())>12)continue;
    vector<int> partners;
    for(int t:feasible){
        bool ok=true;for(int x=0;x<n;x++)if(inc[s][x]+inc[t][x]>12){ok=false;break;}
        if(!ok)continue;
        auto z=minmax(s,t);pair<int,int> p={z.first,z.second};
        for(int r=0;r<22;r++){auto zz=minmax(trans[s][r],trans[t][r]);p=min(p,make_pair(zz.first,zz.second));}
        if(p==make_pair(s,t))partners.push_back(t);
    }
    pairorbits+=partners.size();if(partners.empty())continue;used++;
    fill(d.begin(),d.end(),-1);d[s]=0;q[0]=s;int end=1;
    for(int i=0;i<end;i++){int v=q[i];for(int u:G[v])if(d[u]<0){d[u]=d[v]+1;q[end++]=u;}}
    assert(end==N);
    for(int t:partners){assert(d[t]<=30);if(d[t]==30){far.emplace_back(s,t);cout<<"far orbit "<<dec(V[s])<<" "<<dec(V[t])<<"\n";}}
}
cout<<"potential pair orbits "<<pairorbits<<" bfs sources "<<used<<" far orbits "<<far.size()<<"\n";
long long total=0;int size11=0,size22=0;
for(auto[s,t]:far){
    vector<pair<int,int>> o;for(int r=0;r<22;r++){auto z=minmax(trans[s][r],trans[t][r]);o.emplace_back(z.first,z.second);}
    sort(o.begin(),o.end());o.erase(unique(o.begin(),o.end()),o.end());total+=o.size();
    size11+=o.size()==11;size22+=o.size()==22;
}
cout<<"unordered far pairs "<<total<<" size11 "<<size11<<" size22 "<<size22<<"\n";
assert(pairorbits==2933&&used==1041&&far.size()==413&&total==8998&&size11==8&&size22==405);
}
