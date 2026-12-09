
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using ll=long long; using I=__int128_t;
int K; ll fac[32],choose_[20][20]; 
struct Pat {
    vector<int> a, ord;
    vector<int> pre, suf;
    vector<vector<vector<int>>> pg, sg;
};
vector<Pat> pats;
int code(const vector<int>& a,int lo,int len){
    int z=0;
    for(int i=0;i<len;i++){ int r=0; for(int j=0;j<len;j++)r+=a[lo+j]<a[lo+i]; z=z*8+r;}
    return z;
}
Pat makepat(vector<int>a){
    Pat p; p.a=a; p.ord.resize(K);iota(p.ord.begin(),p.ord.end(),0);
    sort(p.ord.begin(),p.ord.end(),[&](int i,int j){return a[i]<a[j];});
    p.pre.resize(K);p.suf.resize(K);p.pg.resize(K);p.sg.resize(K);
    for(int d=1;d<K;d++){
        p.pre[d]=code(a,0,K-d);p.suf[d]=code(a,d,K-d);
        p.pg[d].resize(K-d+1);p.sg[d].resize(K-d+1);
        int q=0,r=0;
        for(int i:p.ord){
            if(i<K-d)q++;else p.pg[d][q].push_back(i);
            if(i>=d)r++;else p.sg[d][r].push_back(i);
        }
    }
    return p;
}
bool compat(int x,int y,int d){return pats[x].suf[d]==pats[y].pre[d];}
ll num(int x,int y,int d){
    if(!compat(x,y,d))return 0;
    ll r=1;
    for(int g=0;g<=K-d;g++){
        int a=pats[x].sg[d][g].size(), b=pats[y].pg[d][g].size();
        r*=choose_[a+b][a];
    }
    return r;
}
struct Enumerator {
    int x,y,d, aa,bb;
    vector<pair<int,int>> tests;
    vector<int> shared, val;
    ll cnt=0;
    bool match(int start,int p){
        auto &o=pats[p].ord;
        for(int i=1;i<K;i++)if(val[start+o[i-1]]>val[start+o[i]])return false;
        return true;
    }
    void gap(int g,int i,int j,int rank){
        auto &l=pats[x].sg[d][g];auto &r=pats[y].pg[d][g];
        if(i==(int)l.size() && j==(int)r.size()){
            if(g==K-d){
                for(auto [st,p]:tests)if(match(st,p))return;
                cnt++;return;
            }
            val[shared[g]]=rank;gap(g+1,0,0,rank+1);return;
        }
        if(i<(int)l.size()){val[l[i]]=rank;gap(g,i+1,j,rank+1);}
        if(j<(int)r.size()){val[d+r[j]]=rank;gap(g,i,j+1,rank+1);}
    }
    ll run(int xx,int yy,int dd,int A,int B,ll n){
        x=xx;y=yy;d=dd;aa=A;bb=B;
        for(int i=1;i<d;i++)for(int z:{A,B})if(compat(x,z,i)&&compat(z,y,d-i))tests.push_back({i,z});
        if(tests.empty())return n;
        for(int i:pats[x].ord)if(i>=d)shared.push_back(i);
        val.resize(K+d);gap(0,0,0,0);return cnt;
    }
};
pair<ll,ll> shortsum(int a,int b){
    ll P=0,Q=0;
    for(int d=1;d<K;d++){
        ll factor=fac[2*K-1]/fac[K+d];
        for(int x:{a,b})for(int y:{a,b}){
            ll n=num(x,y,d);if(!n)continue;
            Enumerator e;ll c=e.run(x,y,d,a,b,n);
            if(y==a)P+=c*factor;else Q+=c*factor;
        }
    }
    return {P,Q};
}
int findpat(vector<int>a){
    auto it=lower_bound(pats.begin(),pats.end(),a,[](const Pat&p,const vector<int>&v){return p.a<v;});
    assert(it!=pats.end() && it->a==a); return it-pats.begin();
}
int rotation(int a){auto b=pats[a].a;rotate(b.begin(),b.end()-1,b.end());return findpat(b);}
int predecessor(int a,int r){
    auto A=pats[a].a; int last=A.back(); A.pop_back();
    for(int &v:A){v-=v>last;v+=v>=r;}A.insert(A.begin(),r);return findpat(A);
}
bool rep(int a){auto A=pats[a].a,B=A;for(int &x:B)x=K-1-x;return A<B;}
bool exceptional(int a){
    int b=rotation(a);
    int c=num(b,a,1)+num(a,a,1)-num(a,b,1)-num(b,b,1);
    return c==1;
}
struct Rat{ll n,d;};
bool lt(Rat a,Rat b){return I(a.n)*b.d<I(b.n)*a.d;}
Rat maxr(Rat a,Rat b){return lt(a,b)?b:a;}
struct Res{int b;ll P,Q;Rat lo,hi;};
Res bounds(int a,int b){
    auto [P,Q]=shortsum(a,b);
    ll M=fac[2*K-1]/fac[K], den=fac[K]-2*(K-1), hn=8*(K-1);
    ll D=(P-Q)*den, V=(2*M-P-Q)*den, E=hn*M;
    // For small k the uniform H may exceed denominator; return vacuous interval.
    if(V<=E)return {b,P,Q,{-1,1},{1,1}};
    Rat lo={D-E,V+(D-E>=0?E:-E)};
    Rat hi={D+E,V+(D+E>=0?-E:E)};
    lo=maxr(lo,{-1,1});if(lt({1,1},hi))hi={1,1};
    return {b,P,Q,lo,hi};
}
int main(int argc,char**argv){
    K=stoi(argv[1]);assert(K>=3 && K<=7);
    int lo=argc>2?stoi(argv[2]):0, hi=argc>3?stoi(argv[3]):1000000000;
    fac[0]=1;for(int i=1;i<=20;i++)fac[i]=fac[i-1]*i;
    for(int i=0;i<20;i++){choose_[i][0]=choose_[i][i]=1;for(int j=1;j<i;j++)choose_[i][j]=choose_[i-1][j-1]+choose_[i-1][j];}
    vector<int>a(K);iota(a.begin(),a.end(),0);do{pats.push_back(makepat(a));}while(next_permutation(a.begin(),a.end()));
    int total=0,solved=0,remain=0,max_surv=0; long long pairs=0; 
    for(int id=lo;id<(int)pats.size()&&id<hi;id++)if(rep(id)){
        vector<int>cand;
        if(K==7 && !exceptional(id)){
            for(int r=0;r<K;r++){int b=predecessor(id,r);if(b!=id)cand.push_back(b);}
        }else for(int b=0;b<(int)pats.size();b++)if(b!=id)cand.push_back(b);
        vector<Res> rows;Rat lower={-1,1};
        for(int b:cand){auto s=bounds(id,b);lower=maxr(lower,s.lo);rows.push_back(s);}
        vector<int> survivors;for(auto &r:rows)if(!lt(r.hi,lower))survivors.push_back(r.b);
        total++;pairs+=rows.size();remain+=survivors.size();max_surv=max(max_surv,(int)survivors.size());
        if(survivors.size()==1){solved++;cout<<"S "<<id<<" "<<survivors[0]<<"\n";}
        else {cout<<"U "<<id;for(int b:survivors)cout<<" "<<b;cout<<"\n";}
    }
    cerr<<"K "<<K<<" total "<<total<<" solved "<<solved<<" remaining "<<remain<<" max "<<max_surv<<" pairs "<<pairs<<"\n";
}
