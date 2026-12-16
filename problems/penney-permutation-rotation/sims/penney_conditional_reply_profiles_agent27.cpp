#define main unconditional_poset_main
#include "penney_best_response_poset_agent27.cpp"
#undef main
#include <boost/rational.hpp>
using Q=boost::rational<Z>;
vector<Q> lpow;
Q qprob,p,lambda,geom;
int LL;
void set_lambda(){
    lambda=K==4?Q(8,7):Q(fac[K],fac[K]-4);
    lpow.resize(100);lpow[0]=1;for(int i=1;i<100;i++)lpow[i]=lpow[i-1]*lambda;
    p=Q(2,fac[K]);qprob=(K-1)*p;LL=2*K-2;geom=0;
    for(int i=0;i<LL;i++)geom+=lpow[i];geom/=1-qprob*lpow[LL];
}
struct Profile {vector<Q> P,Qc;Q E;size_t peak;long long states;};
Profile conditional_profile(int a,int b,int h){
    int R=h+2*K-2,maxn=K+R-1;
    assert(maxn<=32);
    vector<unordered_map<Key,Mult,Hash>> rows(R);
    int pp[2]={a,b};
    for(int t=0;t<2;t++){
        Key k;k.tag=t;bool ok=append(k,0,pp[t],K);assert(ok);
        rows[0][k]={-1,1};
    }
    vector<Z> pn(R),qn(R);Z rn=0;
    size_t peak=0;long long states=0;
    for(int d=0;d<R;d++){
        auto cur=move(rows[d]);peak=max(peak,cur.size());states+=cur.size();
        for(auto const&[key,m]:cur){
            if(!m.s&&!m.u)continue;
            if(d&&m.s){
                Z cnt=LinExt(key,K+d).go(0);
                if(key.tag==0)pn[d]+=m.s*cnt;else qn[d]+=m.s*cnt;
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
    vector<Q> P(R),Qc(R);
    for(int d=1;d<R;d++){
        P[d]=Q(pn[d]*fac[K],fac[K+d]);Qc[d]=Q(qn[d]*fac[K],fac[K+d]);
    }
    Q E=fac[K]*Q(rn,fac[maxn])*p*lpow[R]*geom;
    return {P,Qc,E,peak,states};
}
pair<Q,Q> bounds(const Profile& C){
    int R=C.P.size();Q Plo=0,Qlo=0,Phi=0,Qhi=0;
    for(int d=1;d<R;d++){
        Q p=C.P[d],q=C.Qc[d];
        Plo+=min(p,p*lpow[d]);Phi+=max(p,p*lpow[d]);
        Qlo+=min(q,q*lpow[d]);Qhi+=max(q,q*lpow[d]);
    }
    Plo-=C.E;Qlo-=C.E;Phi+=C.E;Qhi+=C.E;
    if(Phi>=1 || Qhi>=1)return {Q(-1),Q(1)};
    return {max(Q(-1),(Plo-Qhi)/(Q(2)-Plo-Qhi)), min(Q(1),(Phi-Qlo)/(Q(2)-Phi-Qlo))};
}
vector<Q> exact(const Profile&C,int N){
    vector<Q> s(N+1,Q(1)),ratio(N+1);
    for(int m=K;m<=N;m++){
        s[m]=s[m-1]-Q(2,fac[K])*s[m-K];
        for(int d=1;d<=m-K;d++)s[m]+=(C.P[d]+C.Qc[d])*s[m-K-d]/fac[K];
        assert(s[m]>0);
    }
    for(int m=1;m<=N;m++){
        Q D=0,V=2*s[m];
        for(int d=1;d<=m;d++){
            D+=(C.P[d]-C.Qc[d])*s[m-d];
            V-=(C.P[d]+C.Qc[d])*s[m-d];
        }
        assert(V>0);ratio[m]=D/V;
    }
    return ratio;
}
bool matchrank(const int*val,int p){auto&o=ords[p];for(int j=1;j<K;j++)if(val[o[j-1]]>val[o[j]])return false;return true;}
Profile exact_profile(int a,int b,int h){
    int R=h+2*K-2,maxn=K+R-1;
    const int sh=7*(K-1), gh=sh+3;
    assert(maxn<128 && gh+K<64);
    using UU=uint64_t;
    UU mask=(UU(1)<<K)-1, smask=(UU(1)<<sh)-1;
    unordered_map<UU,Z> cur,nxt;
    for(int p:{a,b}){
        UU state=UU(1)<<gh;for(int i=1;i<K;i++)state|=UU(pats[p][i])<<(7*(i-1));
        cur[state]+=1;
    }
    vector<Z> pn(R),qn(R);Q reach=0;
    int s[8],v[8];
    for(int d=1;d<R;d++){
        int n=K+d-1;
        Z pc=0,qc=0,rd=0;
        nxt.clear();nxt.reserve(cur.size()*2+8);
        for(auto const&[key,ct]:cur){
            UU bits=(key>>gh)&mask,g=(key>>sh)&7,suf=key&smask;
            for(int i=0;i<K-1;i++)s[i]=(suf>>(7*i))&127;
            for(int r=0;r<=n;r++){
                for(int i=0;i<K-1;i++)v[i]=s[i]+(s[i]>=r);v[K-1]=r;
                int tag=matchrank(v,a)?1:(matchrank(v,b)?-1:0);
                UU bit=bits&1,gg=g+1;
                if(tag){
                    bit=(bits>>(K-1))&1;int weight=int(bits&1)-int(bit);
                    if(weight){if(tag==1)pc+=weight*ct;else qc+=weight*ct;}
                    if(d>=h && d-int(g)-1<h)rd+=ct;
                    gg=0;
                }else if(gg==UU(K-1))continue;
                UU nk=((((bits<<1)&mask)|bit)<<gh)|(gg<<sh);
                for(int i=1;i<K;i++)nk|=UU(v[i])<<(7*(i-1));
                nxt[nk]+=ct;
            }
        }
        pn[d]=pc;qn[d]=qc;reach+=Q(rd,fac[K+d]);cur.swap(nxt);
    }
    Q lambda=K==4?Q(8,7):Q(fac[K],fac[K]-4),p(2,fac[K]),q=(K-1)*p;
    vector<Q> lpow(R+2*K);lpow[0]=1;for(int d=1;d<(int)lpow.size();d++)lpow[d]=lpow[d-1]*lambda;
    int LL=2*K-2;Q geom=0;for(int i=0;i<LL;i++)geom+=lpow[i];geom/=1-q*lpow[LL];
    Q E=fac[K]*reach*p*lpow[R]*geom;
    vector<Q> P(R),Qc(R);
    for(int d=1;d<R;d++){P[d]=Q(pn[d]*fac[K],fac[K+d]);Qc[d]=Q(qn[d]*fac[K],fac[K+d]);}
    return {P,Qc,E,0,0};
}
int main(int argc,char**argv){
    init(stoi(argv[1]));int h=stoi(argv[2]),start=stoi(argv[3]),R=h+2*K-2;set_lambda();
    string line;int total=0,solved=0;long long pairs=0,states=0;size_t peak=0;
    while(getline(cin,line)){
        istringstream ss(line);string label;int a,b;if(!(ss>>label>>a))continue;
        vector<int>cand;while(ss>>b)cand.push_back(b);assert(!cand.empty());
        if(start<0){
            for(int p:cand){
                auto s=start==-2?exact_profile(a,p,h):conditional_profile(a,p,h);
                cout<<a<<" "<<p<<" "<<s.E;
                for(int d=1;d<(int)s.P.size();d++)cout<<" "<<s.P[d]<<" "<<s.Qc[d];
                cout<<"\n";cout.flush();
            }
            continue;
        }
        vector<pair<int,pair<Q,Q>>> rows;Q lower=-1;
        vector<Q> best(R);vector<vector<int>> winners(R);
        for(int p:cand){
            auto s=conditional_profile(a,p,h);auto v=bounds(s);lower=max(lower,v.first);
            peak=max(peak,s.peak);states+=s.states;rows.push_back({p,v});
            auto x=exact(s,R-2);
            for(int m=start;m<R-1;m++){
                if(winners[m].empty()||x[m]>best[m]){winners[m].clear();best[m]=x[m];}
                if(x[m]==best[m])winners[m].push_back(p);
            }
        }
        vector<int>surv;for(auto&r:rows)if(r.second.second>=lower)surv.push_back(r.first);
        total++;pairs+=rows.size();
        for(int m=start;m<R-1;m++){
            cout<<"E "<<a<<" "<<m;for(int b:winners[m])cout<<" "<<b;cout<<"\n";
        }
        if(surv.size()==1){solved++;cout<<"S "<<a<<" "<<surv[0]<<"\n";}else{cout<<"U "<<a;for(int p:surv)cout<<" "<<p;cout<<"\n";}
        cout.flush();
    }
    cerr<<"K "<<K<<" h "<<h<<" threshold "<<R-1<<" total "<<total<<" solved "<<solved<<" pairs "<<pairs<<" peak "<<peak<<" states "<<states<<"\n";
}
