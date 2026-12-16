#define main previous_main
#include "penney_best_response_poset_agent27.cpp"
#undef main
#include <boost/rational.hpp>
using Q=boost::rational<Z>;
struct Profile { vector<Z> P,B; Q reach; };
Profile poset_profile(int a,int b,int h){
    const int R=h+2*K-2,maxn=K+R-1;
    assert(maxn<=32 && R<=30);
    vector<unordered_map<Key,Mult,Hash>> rows(R);
    int pp[]={a,b};
    for(int t=0;t<2;t++){
        Key k;k.tag=t;bool ok=append(k,0,pp[t],K);assert(ok);
        rows[0][k]={-1,1};
    }
    Profile s; s.P.resize(R);s.B.resize(R);Z rn=0;
    for(int d=0;d<R;d++){
        auto cur=move(rows[d]);
        for(auto const&[key,m]:cur){
            if(!m.s&&!m.u)continue;
            if(d&&m.s){
                Z cnt=LinExt(key,K+d).go(0);
                (key.tag==0?s.P[d]:s.B[d])+=m.s*cnt;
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
    s.reach=Q(rn,fac[maxn]);return s;
}
bool match(const int* v,int p){auto&o=ords[p];for(int j=1;j<K;j++)if(v[o[j-1]]>v[o[j]])return false;return true;}
Profile insertion_profile(int a,int b,int h){
    const int R=h+2*K-2,maxn=K+R-1;
    using UU=uint64_t;
    const int sh=7*(K-1), gh=sh+3;
    assert(maxn<128 && gh+K<=64);
    const UU mask=(UU(1)<<K)-1, smask=(UU(1)<<sh)-1;
    unordered_map<UU,Z> cur,nxt;
    for(int p:{a,b}){
        UU state=UU(1)<<gh;for(int i=1;i<K;i++)state|=UU(pats[p][i])<<(7*(i-1));
        cur[state]+=1;
    }
    Profile s;s.P.resize(R);s.B.resize(R);s.reach=0;
    int suf[8],v[8];
    for(int d=1;d<R;d++){
        int n=K+d-1;Z crossed=0;
        nxt.clear();nxt.reserve(cur.size()*2+8);
        for(auto const&[key,ct]:cur){
            UU bits=(key>>gh)&mask,g=(key>>sh)&7,sufkey=key&smask;
            for(int i=0;i<K-1;i++)suf[i]=(sufkey>>(7*i))&127;
            for(int r=0;r<=n;r++){
                for(int i=0;i<K-1;i++)v[i]=suf[i]+(suf[i]>=r);v[K-1]=r;
                const int tag=match(v,a)?1:(match(v,b)?-1:0);
                UU bit=bits&1,gg=g+1;
                if(tag){
                    bit=(bits>>(K-1))&1;int weight=int(bits&1)-int(bit);
                    if(weight)(tag==1?s.P[d]:s.B[d])+=weight*ct;
                    if(d>=h && d-int(g)-1<h)crossed+=ct;
                    gg=0;
                }else if(gg==UU(K-1))continue;
                UU nk=((((bits<<1)&mask)|bit)<<gh)|(gg<<sh);
                for(int i=1;i<K;i++)nk|=UU(v[i])<<(7*(i-1));
                nxt[nk]+=ct;
            }
        }
        s.reach+=Q(crossed,fac[K+d]);cur.swap(nxt);
    }
    return s;
}
int main(int argc,char**argv){
    init(stoi(argv[1]));int h=stoi(argv[2]),mode=stoi(argv[3]),R=h+2*K-2;int a,b;string tag;
    while(cin>>tag>>a>>b){
        assert(tag=="U" && a>=0 && a<(int)pats.size() && b>=0 && b<(int)pats.size()&&a!=b);
        Profile s=mode==0?poset_profile(a,b,h):insertion_profile(a,b,h);
        cout<<a<<' '<<b<<' '<<s.reach;
        for(int d=1;d<R;d++)cout<<' '<<Q(s.P[d]*fac[K],fac[K+d])<<' '<<Q(s.B[d]*fac[K],fac[K+d]);
        cout<<'\n';cout.flush();
    }
}
