// The two high requests remaining after a center-high period on a star+edge cut.
#define main prior_two_pair_main
#include "TwoPair91.cpp"
#undef main

void onePairBounds(){
    vector<F> fs;for(R g:types)for(int p=0;p<2;p++)fs.push_back({group(g,p),g,p});
    for(int j=0;j<6;j++){R g{};g[ep[j][0]]=g[ep[j][1]]=1;for(int p=0;p<2;p++)fs.push_back({fm[2*j+p],g,p});}
    using K=pair<U,bool>;map<K,int> seen;vector<K> q{{base,0}};seen[q[0]]=0;
    struct E{int dst;F f;};vector<vector<E>> ed;int loops=0;
    for(size_t i=0;i<q.size();i++){auto [s,lg]=q[i];ed.push_back({});for(auto f:fs){
        bool L=lg||mass(f.g)>=3;U t=canon(conv(s,f.m));if(!allowed(t))continue;
        K key{t,L};auto[it,ins]=seen.emplace(key,q.size());if(ins)q.push_back(key);ed[i].push_back({it->second,f});
        if(it->second==(int)i){assert(mass(f.g)==2);loops++;}else assert(pop(t)>pop(s));}}
    vector<int> ord(q.size());iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return pop(q[i].first)<pop(q[j].first);});
    vector<array<int,7>> mx(q.size());for(auto& x:mx)x.fill(-10000);mx[0].fill(0);
    for(int i:ord)for(auto e:ed[i]){if(i==e.dst)continue;auto g=e.f.g;bool L=mass(g)>=3;array<int,7>w{1,L,L?mass(g):0,L?g[0]:0,L?g[1]:0,L?g[2]:0,L?g[3]:0};for(int j=0;j<7;j++)mx[e.dst][j]=max(mx[e.dst][j],mx[i][j]+w[j]);}
    array<int,7>b{};int n=0;for(size_t i=0;i<q.size();i++)if(q[i].second){n++;for(int j=0;j<7;j++)b[j]=max(b[j],mx[i][j]);}
    assert(q.size()==313&&n==246&&loops==357);assert((b==array<int,7>{5,4,13,8,8,8,8}));
    cout<<"one-pair states "<<q.size()<<" exterior "<<n<<" loops "<<loops<<" mass bound "<<b[2]<<"\n";
}
void margRecord(){
    for(int j=0;j<4;j++)if(deg[j]<3||deg[j]%2==0)return;
    for(int s=1;s<8;s++)if(cut(s)-((s&1)^((s>>1)&1))<3)return;
    R a{0,0,1,1};for(int j=0;j<5;j++)if(mul[2*j]){a[ep[j][0]]++;a[ep[j][1]]++;}for(R g:gs)for(int j=0;j<4;j++)a[j]+=g[j];
    if(*min_element(a.begin(),a.end())<3)return;
    ++nvalid;assert((a==R{3,3,3,3}));
    assert(mul[0]==1||mul[0]==3||mul[0]==5);auto p=mul;p[0]=0;array<int,12> q{};q[4]=q[8]=1;
    bool A=gs==vector<R>{R{1,1,2,0}}&&ps==vector<int>{0}&&p==q;
    bool B=gs==vector<R>{R{1,1,2,0},R{1,1,0,2}}&&ps==vector<int>{0,0}&&p==array<int,12>{};
    assert(A||B);
}
void margEdges(U m,int j){if(j==12){ne++;margRecord();return;}int a=ep[j/2][0],b=ep[j/2][1];U t=m;
    for(int k=0;k<=(a==2||b==2?0:5);k++){mul[j]=k;deg[a]+=k;deg[b]+=k;margEdges(t,j+1);deg[a]-=k;deg[b]-=k;t=canon(conv(t,fm[j]));if(!allowed(t))break;}mul[j]=0;}
void margRec(U m,int rem,int start){if(rem%2==0){ng++;margEdges(m,0);}for(int i=start;i<(int)types.size();i++){
    R g=types[i];if(g[2]||mass(g)>rem)continue;for(int p=0;p<2;p++){U t=canon(conv(m,group(g,p)));if(!allowed(t))continue;
    for(int j=0;j<4;j++)deg[j]+=g[j];gs.push_back(g);ps.push_back(p);margRec(t,rem-mass(g),i);ps.pop_back();gs.pop_back();for(int j=0;j<4;j++)deg[j]-=g[j];}}}
int main(){init();base=canon(fm[10]);assert(pop(base)==2);onePairBounds();
    for(int p=0;p<2;p++){R g{1,1,2,0};deg={1,1,3,1};gs={g};ps={p};U m=canon(conv(base,group(g,p)));if(allowed(m))margRec(m,8,0);}
    cout<<"groups "<<ng<<" leaves "<<ne<<" valid "<<nvalid<<"\n";assert(ng==16&&ne==170&&nvalid==6);cout<<"PASS\n";
}
