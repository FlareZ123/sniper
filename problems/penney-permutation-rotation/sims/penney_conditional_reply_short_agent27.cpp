#define main unconditional_short_main
#include "penney_best_response_short_agent27.cpp"
#undef main
#include <boost/multiprecision/cpp_int.hpp>
#include <boost/rational.hpp>
using Z=boost::multiprecision::cpp_int;
using Q=boost::rational<Z>;
vector<pair<ll,ll>> shortvec(int a,int b){
    vector<pair<ll,ll>> C(K);
    for(int d=1;d<K;d++)for(int x:{a,b})for(int y:{a,b}){
        ll n=num(x,y,d);if(!n)continue;
        Enumerator e;ll c=e.run(x,y,d,a,b,n);
        if(y==a)C[d].first+=c;else C[d].second+=c;
    }
    return C;
}

struct Bounds{Q lo,hi;};
vector<Q> lpow;
Q Hw;
Bounds bounds(const vector<pair<ll,ll>>&C){
    Q Plo=0,Qlo=0,Phi=0,Qhi=0;
    for(int d=1;d<K;d++){
        Q L(fac[K],fac[K+d]);
        Plo+=C[d].first*L; Qlo+=C[d].second*L;
        Phi+=C[d].first*L*lpow[d]; Qhi+=C[d].second*L*lpow[d];
    }
    Plo-=Hw;Qlo-=Hw;Phi+=Hw;Qhi+=Hw;
    if(Phi>=1 || Qhi>=1)return {Q(-1),Q(1)};
    return {max(Q(-1),(Plo-Qhi)/(Q(2)-Plo-Qhi)), min(Q(1),(Phi-Qlo)/(Q(2)-Phi-Qlo))};
}
int main(int argc,char**argv){
    K=stoi(argv[1]);int lo=argc>2?stoi(argv[2]):0, hi=argc>3?stoi(argv[3]):1000000000;
    fac[0]=1;for(int i=1;i<=20;i++)fac[i]=fac[i-1]*i;
    for(int i=0;i<20;i++){choose_[i][0]=choose_[i][i]=1;for(int j=1;j<i;j++)choose_[i][j]=choose_[i-1][j-1]+choose_[i-1][j];}
    Q lambda=K==4?Q(8,7):Q(fac[K],fac[K]-4);
    lpow.resize(3*K+1);lpow[0]=1;for(int i=1;i<(int)lpow.size();i++)lpow[i]=lpow[i-1]*lambda;
    Q p(2,fac[K]),q=(K-1)*p;int LL=2*K-2;Q geometric=0;for(int i=0;i<LL;i++)geometric+=lpow[i];
    Hw=fac[K]*p*p*lpow[K]*geometric/(1-q*lpow[LL]);
    vector<int>a(K);iota(a.begin(),a.end(),0);do{pats.push_back(makepat(a));}while(next_permutation(a.begin(),a.end()));
    int total=0,solved=0,remain=0,max_surv=0; long long pairs=0; 
    for(int id=lo;id<(int)pats.size()&&id<hi;id++)if(rep(id)){
        vector<int>cand;
        if(K==7 && !exceptional(id)){
            for(int r=0;r<K;r++){int b=predecessor(id,r);if(b!=id)cand.push_back(b);}
        }else for(int b=0;b<(int)pats.size();b++)if(b!=id)cand.push_back(b);
        vector<pair<int,Bounds>> rows;Q lower=-1;
        vector<vector<int>> winners(K);
        vector<ll> bestD(K,0),bestV(K,1);
        for(int b:cand){
            auto C=shortvec(id,b);
            ll P=0,Qc=0,M=fac[2*K-1]/fac[K];
            for(int d=1;d<K;d++){
                ll facd=fac[2*K-1]/fac[K+d];P+=C[d].first*facd;Qc+=C[d].second*facd;
                ll D=P-Qc,V=2*M-P-Qc;assert(V>0);
                I u=I(D)*bestV[d],v=I(bestD[d])*V;
                if(winners[d].empty()||u>v){winners[d].clear();bestD[d]=D;bestV[d]=V;u=v;}
                if(u==v)winners[d].push_back(b);
            }
            auto s=bounds(C);lower=max(lower,s.lo);rows.push_back({b,s});
        }
        vector<int>surv;for(auto&r:rows)if(r.second.hi>=lower)surv.push_back(r.first);
        total++;pairs+=rows.size();remain+=surv.size();max_surv=max(max_surv,(int)surv.size());
        for(int d=1;d<K;d++){cout<<"E "<<id<<" "<<d;for(int b:winners[d])cout<<" "<<b;cout<<"\n";}
        if(surv.size()==1){solved++;cout<<"S "<<id<<" "<<surv[0]<<"\n";}
        else {cout<<"U "<<id;for(int b:surv)cout<<" "<<b;cout<<"\n";}
    }
    cerr<<"K "<<K<<" total "<<total<<" solved "<<solved<<" remaining "<<remain<<" max "<<max_surv<<" pairs "<<pairs<<"\n";
}
