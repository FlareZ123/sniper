// Exact integer search; Python companion supplies all affine normal forms.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using LL=long long;
int M,A,B,sgn,H[32][32];
LL nforms=0,nsub=0,ng=0,nQ=0,nmeet=0,nsol=0;
vector<int> F,G,Z,opts[32],Kp,Km,ord,checks;
int x[32],mid;
struct Entry { uint64_t key,packed; bool operator<(const Entry&o) const {return key<o.key;} };
vector<Entry> entries;

void walsh(vector<int>&a){
    for(int w=1;w<M;w*=2)for(int i=0;i<M;i+=2*w)for(int j=0;j<w;j++){
        int u=a[i+j],v=a[i+j+w];a[i+j]=u+v;a[i+j+w]=u-v;
    }
}
bool allowed(int a){return a>=0 && a!=1 && (M!=16||a!=3);}
bool has(const vector<int>&v,int h){return binary_search(v.begin(),v.end(),h);}
int sumhat(int h){
    if(h==0)return A+B;
    return sgn*(1+Z[h])-sgn*16*has(Kp,h)-16*has(Km,h);
}
uint64_t packkey(const vector<int>&v){
    uint64_t key=0;assert(v.size()<=9);
    for(int a:v){assert(-63<=a&&a<=63);key=(key<<7)|(a+63);}
    return key;
}
void decode(uint64_t a,int begin,int end){
    for(int i=begin;i<end;i++){x[ord[i]]=a&31;a>>=5;}
}
void found(){
    nsol++;
    cerr<<"COUNTEREXAMPLE TO WEIGHTED CLAIM\nF:";for(int f:F)cerr<<' '<<f;
    cerr<<"\nx:";for(int i=0;i<M;i++)cerr<<' '<<x[i];
    cerr<<"\ny:";for(int i=0;i<M;i++)cerr<<' '<<G[i]-x[i];cerr<<'\n';
    exit(2);
}
void testfull(uint64_t a,uint64_t b){
    memset(x,0,sizeof x);decode(a,0,mid);decode(b,mid,ord.size());nmeet++;
    int xr=0,yr=0;
    for(int i=0;i<M;i++){if(x[i]&1)xr^=i;if((G[i]-x[i])&1)yr^=i;}
    if(xr||yr)return;
    vector<int>X(x,x+M);walsh(X);
    if(X[0]!=A)return;
    for(int h=1;h<M;h++){
        int y=sumhat(h)-X[h];
        if(X[h]*y!=Z[h]||(X[h]-sgn)%4||(y-sgn)%4)return;
    }
    found();
}
void half(int i,int end,vector<int>&v,uint64_t p,bool first){
    if(i==end){
        if(first)entries.push_back({packkey(v),p});
        else{
            vector<int>want;
            for(int j=0;j<(int)checks.size();j++)want.push_back((j==0?A:-3*sgn)-v[j]);
            for(int a:want)if(abs(a)>63)return;
            uint64_t k=packkey(want);
            auto it=lower_bound(entries.begin(),entries.end(),Entry{k,0});
            for(;it!=entries.end()&&it->key==k;++it)testfull(it->packed,p);
        }
        return;
    }
    int a=ord[i];
    for(int w:opts[a]){
        if(v[0]+w>A)continue;
        for(int j=0;j<(int)checks.size();j++)v[j]+=w*H[checks[j]][a];
        int bit=5*(i-(first?0:mid));assert(bit<=55 && w<=31);
        half(i+1,end,v,p|(uint64_t(w)<<bit),first);
        for(int j=0;j<(int)checks.size();j++)v[j]-=w*H[checks[j]][a];
    }
}
void solve(int Q2){
    assert(Q2>=0&&Q2<700);
    bool dp[24][700]={};dp[0][0]=1;ord.clear();
    for(int a=0;a<M;a++){
        if(!G[a])continue;
        ord.push_back(a);opts[a].clear();int g=G[a];
        for(int w=0;w<=g;w++)if(w<=A&&g-w<=B&&allowed(w)&&allowed(g-w))opts[a].push_back(w);
        bool nxt[24][700]={};
        for(int w:opts[a]){
            int e=w*w+(g-w)*(g-w);
            for(int i=0;i+w<=A;i++)for(int j=0;j+e<=Q2;j++)if(dp[i][j])nxt[i+w][j+e]=1;
        }
        memcpy(dp,nxt,sizeof dp);
    }
    if(!dp[A][Q2])return;
    nQ++;
    if(M==16){
        vector<int>X(M);X[0]=A;
        auto rec=[&](auto&&self,int h)->void{
            if(h==M){
                vector<int>v=X;walsh(v);
                for(int a=0;a<M;a++){
                    if(v[a]%M)return;
                    int w=v[a]/M;
                    if(!allowed(w)||!allowed(G[a]-w))return;
                    x[a]=w;
                }
                nmeet++;found();
            }
            // Every allowed value is a signed divisor, with the other factor fixed by sumhat.
            for(int u=-A;u<=A;u++){
                int v=sumhat(h)-u;
                if((u-sgn)%4||(v-sgn)%4||abs(v)>B||u*v!=Z[h])continue;
                X[h]=u;self(self,h+1);
            }
        };
        rec(rec,1);return;
    }
    checks={0};for(int h:Kp)if(checks.size()<9)checks.push_back(h);
    sort(ord.begin(),ord.end(),[](int a,int b){return opts[a].size()>opts[b].size();});
    vector<int>u,v;LL pu=1,pv=1;
    for(int a:ord){
        if((pu<=pv||v.size()==12)&&u.size()<12){u.push_back(a);pu*=opts[a].size();}
        else{v.push_back(a);pv*=opts[a].size();}
    }
    assert(u.size()<=12&&v.size()<=12);
    mid=u.size();ord=u;ord.insert(ord.end(),v.begin(),v.end());
    entries.clear();entries.reserve(pu);vector<int>vv(checks.size());
    half(0,mid,vv,0,true);sort(entries.begin(),entries.end());half(mid,ord.size(),vv,0,false);
}
void form(const vector<pair<int,int>>&rows){
    nforms++;Z=F;walsh(Z);int Ef=0;for(int f:F)Ef+=f*f;
    vector<int>ep,em;
    for(int h=1;h<M;h++){if(Z[h]==9)ep.push_back(h);if(Z[h]==-15)em.push_back(h);}
    auto eval=[&](int Q){
        nsub++;
        G.resize(M);
        for(int a=0;a<M;a++){
            int num=(sgn==1?32:64);
            for(int h:Kp)num-=sgn*16*H[h][a];
            for(int h:Km)num-=16*H[h][a];
            if(num%M)return;
            G[a]=sgn*(F[a]+(a==0))+num/M;
            if(!allowed(G[a]))return;
        }
        ng++;solve(Q);
    };
    Kp.clear();Km.clear();
    if(sgn==1){
        int threshold=97-896/M;
        int maxk=min((int)ep.size(),(Ef-threshold)*M/64),n=ep.size();
        assert(n<32);
        for(uint32_t s=0;s<(1u<<n);s++){
            int k=__builtin_popcount(s);
            if(k>maxk||(32-16*k)%M)continue;
            Kp.clear();for(int i=0;i<n;i++)if(s>>i&1)Kp.push_back(ep[i]);
            eval(Ef+1+896/M-64*k/M);
        }
    }else{
        for(auto [l,k]:rows){
            if(l>(int)ep.size()||k>(int)em.size())continue;
            int Q=Ef+1+768/M-(64*l+192*k)/M;
            auto choosem=[&](auto&&self,int i,int rem)->void{
                if(!rem){eval(Q);return;}
                for(int j=i;j<=(int)em.size()-rem;j++){
                    Km.push_back(em[j]);self(self,j+1,rem-1);Km.pop_back();
                }
            };
            auto choosep=[&](auto&&self,int i,int rem)->void{
                if(!rem){choosem(choosem,0,k);return;}
                for(int j=i;j<=(int)ep.size()-rem;j++){
                    Kp.push_back(ep[j]);self(self,j+1,rem-1);Kp.pop_back();
                }
            };
            Kp.clear();Km.clear();choosep(choosep,0,l);
        }
    }
}
int main(int argc,char**argv){
    assert(argc==3);int split=atoi(argv[1]);M=atoi(argv[2]);
    assert((split==42||split==46)&&(M==16||M==32));
    A=split/2;B=46-A;sgn=split==42?1:-1;
    for(int h=0;h<M;h++)for(int a=0;a<M;a++)H[h][a]=__builtin_parity(h&a)?-1:1;
    F.resize(M);
    while(cin>>F[0]){
        for(int a=1;a<M;a++)assert(bool(cin>>F[a]));
        int n;assert(bool(cin>>n));vector<pair<int,int>>rows(n);
        for(auto&[l,k]:rows)assert(bool(cin>>l>>k));
        form(rows);
    }
    cout<<nforms<<' '<<nsub<<' '<<ng<<' '<<nQ<<' '<<nmeet<<' '<<nsol<<'\n';
}
