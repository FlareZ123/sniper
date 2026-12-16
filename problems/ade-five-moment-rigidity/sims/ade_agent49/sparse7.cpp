// Exact seventh-moment non-A support <=4 reduction and A completion.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using U=uint64_t;
const int NMAX=232,JMAX=8;
using V=array<I,JMAX+1>; using Key=array<uint32_t,JMAX>;
int N,J;uint32_t L;
I parse(const string&s){I n=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');n=10*n+s[i]-'0';}return neg?-n:n;}
uint32_t mod(I v){v%=L;return v<0?v+L:v;}
Key neg(Key a){for(auto&v:a)v=v?L-v:0;return a;}
Key add(Key a,const Key&b){for(int i=0;i<J;i++){U u=U(a[i])+b[i];a[i]=u>=L?u-L:u;}return a;}
struct Type{int rank,ex;V b{};};vector<Type> types;
struct Term{int t,c,p,q;Key k{};};vector<Term> terms;
struct Pair{Key k;int a,b;};vector<Pair> pairs;
struct Form{int a,b;};vector<Form> forms;
I B[NMAX][JMAX+1],M[NMAX][JMAX+1][NMAX];
vector<vector<vector<I>>> F,coef;
U candidates[7]{},calls[7]{},nodes[7]{},hits[7]{};
array<int,NMAX> x{}; vector<int> current;int support;
void report(int p,int q){++hits[support];cout<<"HIT rank="<<N-p<<" nonA=";for(int u:current){auto t=terms[u];auto a=types[t.t];cout<<(a.ex?'E':'D')<<a.rank<<":"<<t.c<<",";}cout<<" A=";for(int r=1;r<=N;r++)if(x[r])cout<<r<<":"<<x[r]<<",";cout<<"\n";}
void dfs(int m,int p,int q,V t){
    ++nodes[support];assert(t[1]==p-q);m=min(m,max({J,p,q}));
    for(int j=J;j>=2;j--)if(t[j]>M[m][j][p]||t[j]<-M[m][j][q])return;
    for(int h=0;h<(int)forms.size();h++){I z=0;auto[a,b]=forms[h];for(int j=1;j<=a+b;j++)z+=coef[m][h][j]*t[j];if(z>F[m][h][p]||z<-F[m][h][q])return;}
    if(m==J){for(int k=J;k>=1;k--){I c=t[k];if(c>p/k||c<-q/k)return;x[k]=int(c);if(c>0)p-=int(c)*k;else q+=int(c)*k;for(int j=1;j<=k;j++)t[j]-=c*B[k][j];}assert(p==q);for(int j=1;j<=J;j++)assert(!t[j]);report(p,q);return;}
    for(int c=-q/m;c<=p/m;c++){V w=t;for(int j=1;j<=J;j++)w[j]-=I(c)*B[m][j];x[m]=c;dfs(m-1,p-max(c,0)*m,q-max(-c,0)*m,w);}x[m]=0;
}
void candidate(vector<int> ids){
    assert(!ids.empty()&&terms[ids[0]].c>0);int p=N,q=N,last=-1;V t{};support=ids.size();Key k{};
    for(int u:ids){auto a=terms[u];assert(a.t>last);last=a.t;p-=a.p;q-=a.q;k=add(k,a.k);for(int j=1;j<=J;j++)t[j]-=I(a.c)*types[a.t].b[j];}
    assert(k==Key{});if(p<0||q<0)return;++candidates[support];
    for(int j=1;j<=J;j++){assert(t[j]%L==0);t[j]/=L;}
    current=ids;x.fill(0);++calls[support];dfs(max({J,p,q}),p,q,t);
}
void prepare(){
    for(int k=0;k<=N;k++){B[k][0]=1;for(int j=1;j<=J&&j<=k;j++)B[k][j]=B[k-1][j-1]+B[k-1][j];}
    for(int a=1;a<J;a++)for(int b=J-a;b>=1;b--)forms.push_back({a,b});
    F.assign(N+1,vector<vector<I>>(forms.size(),vector<I>(N+1)));coef.assign(N+1,vector<vector<I>>(forms.size(),vector<I>(J+1)));
    for(int m=J;m<=N;m++){
        for(int j=2;j<=J;j++)for(int s=0;s<=N;s++)M[m][j][s]=(s/m)*B[m][j]+B[s%m][j];
        for(int h=0;h<(int)forms.size();h++){auto[a,b]=forms[h];I val[NMAX]{};for(int k=0;k<=m;k++)val[k]=B[m-k][a]*B[k][b];I tab[JMAX+1]{};for(int k=0;k<=J;k++)tab[k]=val[k];for(int j=0;j<=J;j++){coef[m][h][j]=tab[0];for(int k=0;k<J-j;k++)tab[k]=tab[k+1]-tab[k];}assert(coef[m][h][0]==0);for(int k=0;k<=m;k++){I v=0;for(int j=1;j<=J;j++)v+=coef[m][h][j]*B[k][j];assert(v==val[k]);}for(int s=0;s<=N;s++)for(int k=1;k<=min(m,s);k++)F[m][h][s]=max(F[m][h][s],F[m][h][s-k]+val[k]);}
    }
}

// A checked exact quotient for the eight coordinates at J=8.
// First four are integral; the last four residues are determined by z and a.
U pack(Key k){
    assert(J==8&&L==874053180);for(int i=0;i<4;i++)assert(k[i]==0);
    U z=k[7],u=mod(I(k[6])-I(98122596)*z);assert(u%(L/6)==0);U a=u/(L/6);
    assert(k[4]==mod(I(674269596)*z));assert(k[5]==mod(I(476467992)*z+I(L/2)*a));
    return (z<<3)|a;
}
U padd(U x,U y){U z=(x>>3)+(y>>3),a=(x&7)+(y&7);return ((z>=L?z-L:z)<<3)|(a>=6?a-6:a);}
U pneg(U x){U z=x>>3,a=x&7;return ((z?L-z:0)<<3)|(a?6-a:0);}
U canon(U x){return min(x,pneg(x));}
const int SH=28,NSH=16; const U SM=(U(1)<<SH)-1;
U record(U k,uint32_t ids){U ck=canon(k);return ((ck&SM)<<33)|(U(k!=ck)<<32)|ids;}
vector<U> triple[NSH],paircanon[NSH];vector<int> positive_terms,plusid,op;
vector<U> tk;
array<int,3> decode3(uint32_t x){return {positive_terms[x>>22],int((x>>11)&2047),int(x&2047)};}
array<int,2> decode2(uint32_t x){return {positive_terms[x>>11],int(x&2047)};}
void six(){
    assert(terms.size()<=2048);plusid.assign(terms.size(),-1);op.resize(terms.size());tk.resize(terms.size());
    for(int i=0;i<(int)terms.size();){int j=i+1;while(j<(int)terms.size()&&terms[j].t==terms[i].t)j++;for(int k=i;k<j;k++){op[k]=i+j-1-k;assert(terms[op[k]].c==-terms[k].c);if(terms[k].c>0){plusid[k]=positive_terms.size();positive_terms.push_back(k);}tk[k]=pack(terms[k].k);}i=j;}
    assert(positive_terms.size()<=1024);
    for(auto&p:pairs)if(terms[p.a].c>0){U k=padd(tk[p.a],tk[p.b]),c=canon(k);assert(c>>SH<NSH);paircanon[c>>SH].push_back(record(k,(uint32_t(plusid[p.a])<<11)|p.b));}
    // Each positive-oriented triple is represented exactly once. No hash.
    for(int h=0;h<NSH;h++)triple[h].reserve(11500000);
    U nt=0;
    for(auto&p:pairs)if(terms[p.a].c>0){int a=p.a,b=p.b;int pp=N-terms[a].p-terms[b].p,qq=N-terms[a].q-terms[b].q;U k=padd(tk[a],tk[b]);
        for(int c=b+1;c<(int)terms.size();c++)if(terms[b].t<terms[c].t&&terms[c].p<=pp&&terms[c].q<=qq){U v=padd(k,tk[c]),cv=canon(v);assert(cv>>SH<NSH);triple[cv>>SH].push_back(record(v,(uint32_t(plusid[a])<<22)|(uint32_t(b)<<11)|c));++nt;}}
    cout<<"canonical triples="<<nt<<" (expected half of all signed triples)\n";cout.flush();
    U groups=0,raw5=0,raw6=0;
    for(int sh=0;sh<NSH;sh++){
        auto &v=triple[sh],&u=paircanon[sh];sort(v.begin(),v.end());sort(u.begin(),u.end());size_t l=0;
        for(size_t i=0,j;i<v.size();i=j){U ck=v[i]>>33;for(j=i+1;j<v.size()&&(v[j]>>33)==ck;j++);++groups;U full=(U(sh)<<SH)|ck;bool self=full==pneg(full);
            while(l<u.size()&&(u[l]>>33)<ck)l++;size_t r=l;while(r<u.size()&&(u[r]>>33)==ck)r++;
            for(size_t h=l;h<r;h++){auto ab=decode2(uint32_t(u[h]));for(size_t k=i;k<j;k++){auto abc=decode3(uint32_t(v[k]));if(terms[ab[1]].t>=terms[abc[0]].t)continue;++raw5;bool flip=((u[h]^v[k])&(U(1)<<32))==0;if(self)candidate({ab[0],ab[1],abc[0],abc[1],abc[2]});if(flip||self)candidate({ab[0],ab[1],op[abc[0]],op[abc[1]],op[abc[2]]});else candidate({ab[0],ab[1],abc[0],abc[1],abc[2]});}}
            for(size_t h=i;h<j;h++){auto a=decode3(uint32_t(v[h]));for(size_t k=i;k<j;k++){auto b=decode3(uint32_t(v[k]));if(terms[a[2]].t>=terms[b[0]].t)continue;++raw6;bool flip=((v[h]^v[k])&(U(1)<<32))==0;if(self)candidate({a[0],a[1],a[2],b[0],b[1],b[2]});if(flip||self)candidate({a[0],a[1],a[2],op[b[0]],op[b[1]],op[b[2]]});else candidate({a[0],a[1],a[2],b[0],b[1],b[2]});}}
        }
        cout<<"shard="<<sh<<" records="<<v.size()<<" groups="<<groups<<" raw5="<<raw5<<" raw6="<<raw6<<" feasible5="<<candidates[5]<<" feasible6="<<candidates[6]<<" nodes5="<<nodes[5]<<" nodes6="<<nodes[6]<<" hits="<<hits[5]+hits[6]<<"\n";cout.flush();vector<U>().swap(v);
    }
}

int main(){int T;cin>>N>>J>>L>>T;assert(N<NMAX&&J<=JMAX&&J>=2&&L>0);types.resize(T);
    for(auto&a:types){cin>>a.rank>>a.ex;for(int j=1;j<=J;j++){string s;cin>>s;a.b[j]=parse(s);}assert(a.b[1]==I(L)*a.rank);}
    for(int i=0;i<T;i++)for(int c=-N/types[i].rank;c<=N/types[i].rank;c++)if(c){Term t{i,c,max(c,0)*types[i].rank,max(-c,0)*types[i].rank,{}};for(int j=1;j<=J;j++)t.k[j-1]=mod(I(c)*types[i].b[j]);terms.push_back(t);}
    for(int i=0;i<(int)terms.size();i++)for(int j=i+1;j<(int)terms.size();j++)if(terms[i].t<terms[j].t&&terms[i].p+terms[j].p<=N&&terms[i].q+terms[j].q<=N)pairs.push_back({add(terms[i].k,terms[j].k),i,j});
    sort(pairs.begin(),pairs.end(),[](auto&a,auto&b){if(a.k!=b.k)return a.k<b.k;if(a.a!=b.a)return a.a<b.a;return a.b<b.b;});
    auto range=[&](Key k){return make_pair(lower_bound(pairs.begin(),pairs.end(),k,[](const Pair&a,const Key&b){return a.k<b;}),upper_bound(pairs.begin(),pairs.end(),k,[](const Key&a,const Pair&b){return a<b.k;}));};
    cout<<"N="<<N<<" J="<<J<<" L="<<L<<" types="<<T<<" signed_terms="<<terms.size()<<" pairs="<<pairs.size()<<"\n";cout.flush();
    prepare();
    for(int i=0;i<(int)terms.size();i++)if(terms[i].c>0){if(terms[i].k==Key{})candidate({i});auto[a,b]=range(neg(terms[i].k));for(;a!=b;++a)if(terms[i].t<terms[a->a].t)candidate({i,a->a,a->b});}
    auto[a,b]=range(Key{});for(;a!=b;++a)if(terms[a->a].c>0)candidate({a->a,a->b});
    for(const auto&p:pairs)if(terms[p.a].c>0){auto[u,v]=range(neg(p.k));for(;u!=v;++u)if(terms[p.b].t<terms[u->a].t)candidate({p.a,p.b,u->a,u->b});}
    six();
    for(int s=1;s<=6;s++)cout<<"support="<<s<<" feasible_residue_patterns="<<candidates[s]<<" calls="<<calls[s]<<" nodes="<<nodes[s]<<" hits="<<hits[s]<<"\n";
}
