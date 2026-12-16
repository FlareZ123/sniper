
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Z=boost::multiprecision::cpp_int;
using U=uint32_t;
struct Rat{ Z n,d; };
bool lt(const Rat&a,const Rat&b){return a.n*b.d<b.n*a.d;}
Rat maxr(const Rat&a,const Rat&b){return lt(a,b)?b:a;}
int K;
vector<vector<int>> pats,ords;
vector<Z> fac;
void init(int k){
    K=k;assert(K>=3&&K<=7);fac.resize(200);fac[0]=1;for(int i=1;i<200;i++)fac[i]=fac[i-1]*i;
    vector<int>a(k);iota(a.begin(),a.end(),0);
    do{pats.push_back(a);auto o=a;sort(o.begin(),o.end(),[&](int i,int j){return a[i]<a[j];});ords.push_back(o);}while(next_permutation(a.begin(),a.end()));
}
struct Key{
    array<U,32> pred{};
    unsigned char tag=0;
    bool operator==(const Key&b)const{return tag==b.tag && pred==b.pred;}
};
struct Hash{size_t operator()(const Key&k)const{
    size_t r=k.tag;
    for(U p:k.pred){r^=size_t(p)+0x9e3779b97f4a7c15ULL+(r<<6)+(r>>2);}
    return r;
}};
struct Mult{long long s=0,u=0;};
bool append(Key&key,int start,int pat,int n){
    auto&o=ords[pat];
    for(int j=1;j<K;j++){
        int x=start+o[j-1], y=start+o[j];
        if((key.pred[x]>>y)&1)return false;
        if((key.pred[y]>>x)&1)continue;
        U add=key.pred[x]|(U(1)<<x);
        U yy=U(1)<<y;
        for(int i=0;i<n;i++)if(i==y || (key.pred[i]&yy)){
            key.pred[i]|=add;
            if(key.pred[i]&(U(1)<<i))return false;
        }
    }
    return true;
}
struct LinExt{
    const Key&k; int n; U all;
    unordered_map<U,Z> memo;
    LinExt(const Key&kk,int nn):k(kk),n(nn),all(n==32?~U(0):((U(1)<<n)-1)){}
    Z go(U done){
        if(done==all)return 1;
        auto it=memo.find(done);if(it!=memo.end())return it->second;
        Z z=0;U todo=all^done;
        while(todo){
            int i=__builtin_ctz(todo);todo&=todo-1;
            if((k.pred[i]&~done)==0)z+=go(done|(U(1)<<i));
        }
        memo.emplace(done,z);return z;
    }
};
struct Result{int b;Rat lo,hi;Z D,V,E;size_t peak;long long states;};
Result poset(int a,int b,int h){
    int R=h+2*K-2,maxn=K+R-1;
    assert(h>=1 && maxn<=32 && R<=30);
    vector<unordered_map<Key,Mult,Hash>> rows(R);
    int pp[2]={a,b};
    for(int t=0;t<2;t++){
        Key k;k.tag=t;bool ok=append(k,0,pp[t],K);assert(ok);
        rows[0][k]={-1,1};
    }
    Z cn=0,tn=0,rn=0;
    size_t peak=0;long long states=0;
    for(int d=0;d<R;d++){
        auto cur=move(rows[d]);peak=max(peak,cur.size());states+=cur.size();
        for(auto const&[key,m]:cur){
            if(!m.s&&!m.u)continue;
            if(d){
                if(m.s){Z cnt=LinExt(key,K+d).go(0);
                    Z scale=fac[maxn]/fac[K+d];
                    cn+=(key.tag==0?1:-1)*m.s*cnt*scale;
                    tn+=m.s*cnt*scale;
                }
            }
            for(int e=1;e<K && d+e<R;e++)for(int t=0;t<2;t++){
                Key z=key;z.tag=t;int nd=d+e;
                if(!append(z,nd,pp[t],K+nd))continue;
                if(d<h&&nd>=h&&m.u){
                    Z cnt=LinExt(z,K+nd).go(0);
                    rn+=m.u*cnt*(fac[maxn]/fac[K+nd]);
                }
                if(m.s||(nd<h&&m.u)){
                    auto &v=rows[nd][z];v.s-=m.s;if(nd<h)v.u+=m.u;
                }
            }
        }
    }
    Z den=fac[K]-2*(K-1);
    Z D=fac[K]*cn*den,V=(2*fac[maxn]-fac[K]*tn)*den,E=2*(2*K-2)*fac[K]*rn;
    if(V<=E)return {b,{-1,1},{1,1},D,V,E,peak,states};
    Z low=D-E,high=D+E;
    Rat lo={low,V+(low>=0?E:-E)},hi={high,V+(high>=0?-E:E)};
    lo=maxr(lo,{-1,1});if(lt({1,1},hi))hi={1,1};
    return {b,lo,hi,D,V,E,peak,states};
}
int main(int argc,char**argv){
    init(stoi(argv[1]));int h=stoi(argv[2]);
    string line;int total=0,solved=0;long long pairs=0,states=0;size_t peak=0;
    while(getline(cin,line)){
        istringstream ss(line);string label;int a,b;if(!(ss>>label>>a))continue;
        vector<int>cand;
        if(label=="A"){for(int i=0;i<(int)pats.size();i++)if(i!=a)cand.push_back(i);}
        else {assert(label=="U");while(ss>>b)cand.push_back(b);}
        assert(!cand.empty());
        vector<Result>rows;Rat lower={-1,1};
        for(int p:cand){auto s=poset(a,p,h);lower=maxr(lower,s.lo);peak=max(peak,s.peak);states+=s.states;rows.push_back(move(s));}
        vector<int>surv;for(auto&r:rows)if(!lt(r.hi,lower))surv.push_back(r.b);
        total++;pairs+=rows.size();if(surv.size()==1){solved++;cout<<"S "<<a<<" "<<surv[0]<<"\n";}else{cout<<"U "<<a;for(int p:surv)cout<<" "<<p;cout<<"\n";}
        cout.flush();
        if(argc>3){for(auto&r:rows)cerr<<"row "<<a<<" "<<r.b<<" D "<<r.D<<" V "<<r.V<<" E "<<r.E<<" peak "<<r.peak<<" states "<<r.states<<"\n";}
    }
    cerr<<"K "<<K<<" h "<<h<<" total "<<total<<" solved "<<solved<<" pairs "<<pairs<<" peak "<<peak<<" states "<<states<<"\n";
}
