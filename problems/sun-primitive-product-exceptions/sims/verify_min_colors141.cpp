#include <bits/stdc++.h>
// Independent exact replay: classify two-label cycles in odd fields and
// construct three-label cycles in nonzero even-field shifts.
using namespace std; using ll=long long;
vector<int> factors(int n){vector<int> r;for(int p=2;p*p<=n;p++)if(n%p==0){r.push_back(p);while(n%p==0)n/=p;}if(n>1)r.push_back(n);return r;}
struct Field{int q,p,e;vector<int> mod,ex,log;Field(int q):q(q){p=factors(q)[0];int z=q;e=0;while(z%p==0){z/=p;e++;}assert(z==1);int n=q-1;auto f=factors(n); if(e==1){for(int g=2;g<q;g++){bool ok=true;for(int l:f)if(power(g,n/l)==1)ok=false;if(ok&&build(g))return;}}else{for(int m=1;m<q;m++){if(m%p==0)continue;mod.clear();int u=m;for(int i=0;i<e;i++){mod.push_back(u%p);u/=p;} // polynomial x^e + mod ; full order of x proves field
if(build(p))return;}}throw runtime_error("field not found");}
int add(int a,int b){if(e==1)return (a+b)%p;int r=0,w=1;for(int i=0;i<e;i++){r+=((a%p+b%p)%p)*w;a/=p;b/=p;w*=p;}return r;}
int mul(int a,int b){if(e==1)return ll(a)*b%p;vector<int> A(e),B(e),C(2*e-1);for(int i=0;i<e;i++){A[i]=a%p;a/=p;B[i]=b%p;b/=p;}for(int i=0;i<e;i++)for(int j=0;j<e;j++)C[i+j]=(C[i+j]+A[i]*B[j])%p;for(int i=2*e-2;i>=e;i--)for(int j=0;j<e;j++)C[i-e+j]=(C[i-e+j]+p-C[i]*mod[j]%p)%p;int r=0;for(int i=e-1;i>=0;i--)r=r*p+C[i];return r;}
int power(int a,int b){int r=1;while(b){if(b%2)r=mul(r,a);a=mul(a,a);b/=2;}return r;}
bool build(int g){ex.assign(q-1,0);log.assign(q,-1);int x=1;for(int i=0;i<q-1;i++){if(!x||log[x]!=-1)return false;ex[i]=x;log[x]=i;x=mul(x,g);}return x==1;}
};

using U=uint32_t;
vector<U> fac(U n){vector<U>r;for(U p=2;p*p<=n;p++)if(n%p==0){r.push_back(p);while(n%p==0)n/=p;}if(n>1)r.push_back(n);return r;}
struct GF2 {U q,n,mod;vector<U> ex;U xtime(U a)const{return (a<<1)^((a&(q>>1))?mod:0);}U mul(U a,U b)const{U c=0;while(b){if(b&1)c^=a;b>>=1;a=xtime(a);}return c;}U power(U a,U b)const{U c=1;while(b){if(b&1)c=mul(c,a);a=mul(a,a);b>>=1;}return c;}GF2(int f):q(1u<<f),n(q-1){auto pf=fac(n);for(U m=1;m<q;m+=2){mod=q|m;if(power(2,n)!=1)continue;bool good=true;for(U p:pf)if(power(2,n/p)==1){good=false;break;}if(!good)continue;ex.resize(n);U x=1;for(U i=0;i<n;i++){ex[i]=x;x=xtime(x);}assert(x==1);return;}throw runtime_error("no field");}};

const map<pair<int,int>, vector<int>> explicit_cycles={
    {{9,3},{0,1,7,2,4,5,3,6}},
    {{11,4},{1,0,6,2,4,8,3,9,7,5}},
    {{11,8},{2,3,1,5,9,7,8,6,0,4}},
    {{11,3},{1,4,8,0,2,6,9,3,5,7}},
    {{13,1},{0,5,7,10,2,3,6,11,1,4,8,9}},
    {{13,2},{1,7,2,0,9,5,4,10,11,3,6,8}},
    {{13,8},{2,4,3,1,6,0,7,9,10,8,11,5}},
    {{13,3},{1,2,0,4,10,6,8,7,9,5,11,3}},
    {{13,6},{0,8,4,5,7,1,11,10,2,6,3,9}},
    {{25,1},{1,0,2,23,5,20,6,19,9,16,10,15,13,12,14,11,17,8,18,7,21,4,22,3}},
    {{25,22},{1,5,6,20,15,11,0,2,4,22,13,17,9,21,14,12,18,8,3,23,7,19,16,10}},
    {{31,3},{1,3,26,6,23,9,20,14,15,17,12,22,10,19,13,16,18,11,21,8,24,5,29,0,2,27,7,25,4,28}},
    {{43,5},{3,2,4,1,5,0,6,10,38,9,39,8,40,7,41,17,30,18,29,19,28,20,27,31,16,32,15,33,14,34,24,23,25,22,26,21,37,11,36,12,35,13}},
};

// A finite graph on 10 vertices: check every selected edge subset of a
// three-label graph. This is a lower-bound certificate for the minimum four.
void min_four() {
    const int n=10;
    vector<int>D={1,2,6,8};
    const vector<int> expected={1,0,1,0};
    for(int drop=0;drop<4;drop++) {
        vector<pair<int,int>> E;
        for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)
            for(int j=0;j<4;j++) if(j!=drop&&(x+y)%n==D[j]){E.push_back({x,y});break;}
        int factors=0;assert(E.size()<31);
        for(unsigned mask=0;mask<(1u<<E.size());mask++) {
            if(__builtin_popcount(mask)!=n)continue;
            vector<vector<int>> adj(n);
            for(unsigned i=0;i<E.size();i++)if(mask>>i&1){auto [x,y]=E[i];adj[x].push_back(y);adj[y].push_back(x);}
            if(any_of(adj.begin(),adj.end(),[](auto&v){return v.size()!=2;}))continue;
            vector<bool> seen(n,false);vector<int> sizes;
            for(int x=0;x<n;x++)if(!seen[x]){int k=0,v=x,w=-1;while(!seen[v]){seen[v]=true;k++;int u=adj[v][0]==w?adj[v][1]:adj[v][0];w=v;v=u;}sizes.push_back(k);}
            sort(sizes.begin(),sizes.end());assert((sizes==vector<int>{5,5}));factors++;
        }
        assert(factors==expected[drop]);
    }
}
void check_odd(){
    const int LIMIT=40000001;
    using I=__int128_t;
    const I m=40000000,P9=223092870;
    assert((m-256)*(m-256)>I(6144)*6144*(m+1));
    assert(2*P9>=3*I(512)*512*512);
    vector<int>spf(LIMIT+1);
    for(int p=2;p<=LIMIT;p++)if(!spf[p])for(int j=p;j<=LIMIT;j+=p)if(!spf[j])spf[j]=p;
    const set<pair<int,int>> expected={{9,3},{11,2},{11,4},{11,8},{11,3},
        {13,1},{13,2},{13,8},{13,3},{13,6},{25,1},{25,22},{31,3},{43,5}};
    set<pair<int,int>> exceptions;
    uint64_t fast=0,general=0,reps=0,expanded=0;
    int residual=0,maxq=0;
    for(int q=9;q<=LIMIT;q+=2){
        int p=spf[q],z=q;while(z%p==0)z/=p;if(z!=1)continue;
        int n=q-1;z=n;int phi=n,W=1,rad=1;
        while(z>1){p=spf[z];rad*=p;phi=phi/p*(p-1);W*=2;while(z%p==0)z/=p;}
        ll lo=0,hi=1;while(hi*hi<q)hi*=2;while(hi-lo>1){ll mid=(lo+hi)/2;if(mid*mid>=q)hi=mid;else lo=mid;}
        ll L=(ll(phi)*(1+ll(W-1)*hi)+n-1)/n,d=phi-1;int Wm=n%4==0?W:W/2;
        if(d>L && I(d-L)*(d-L)>I(2)*Wm*L*L)continue;
        residual++;maxq=q;
        Field F(q);vector<char>prim(q),idx(n,1);
        for(int l:factors(n))for(int i=0;i<n;i+=l)idx[i]=0;
        for(int i=0;i<n;i++)prim[F.ex[i]]=idx[i];
        assert(count(prim.begin(),prim.end(),1)==phi);
        vector<int>D;
        for(int j=-1;j<rad;j++) {
            int a=j<0?0:F.ex[j];
            auto allowed=[&](int i){return prim[F.add(a,F.ex[i])];};
            bool yes=false;
            // Fixed difference 2, then exact E1 search over every odd pair.
            for(int i=1;i<n;i+=2)if(allowed(i)&&allowed((i+2)%n)){yes=true;break;}
            if(yes){fast++;continue;}
            D.clear();for(int i=1;i<n;i+=2)if(allowed(i))D.push_back(i);
            for(int s:D){for(int t:D)if(gcd(abs(s-t),n)==2){yes=true;break;}if(yes)break;}
            if(yes){general++;continue;}
            assert(expected.count({q,a})==1);
            assert(exceptions.emplace(q,a).second);expanded+=n/rad;
            if(q==11&&a==2){
                for(int x:{2,9}){vector<int>N;for(int y=1;y<q;y++)if(x!=y&&prim[F.add(a,F.mul(x,y))])N.push_back(y);assert((N==vector<int>{3,8}));}
                continue;
            }
            const auto &cyc=explicit_cycles.at({q,a});
            assert((int)cyc.size()==n);vector<char>seen(n);set<int>colors;
            for(int i=0;i<n;i++){int x=cyc[i],y=cyc[(i+1)%n];assert(x>=0&&x<n&&y>=0&&y<n&&!seen[x]);seen[x]=1;int sum=(x+y)%n;assert(allowed(sum));colors.insert(sum);}
            assert(colors.size()==size_t(q==11&&a==4?4:3));
            if(q==11&&a==4){vector<int>S;for(int i=0;i<n;i++)if(allowed(i))S.push_back(i);assert((S==vector<int>{1,2,6,8}));}
        }
        reps+=rad+1;
    }
    assert(residual==852&&maxq==33093061&&reps==215456952&&fast==215456888&&general==50);
    assert(exceptions==expected&&expanded==28&&explicit_cycles.size()==13);
    min_four();
    cout<<"ODD fields="<<residual<<" reps="<<reps<<" fast="<<fast<<" general="<<general<<" exception_orbits="<<exceptions.size()<<" expanded="<<expanded<<"\n";
}
void check_even(){
    ll sum=0,fast=0,broader=0;
    // Exact arithmetic companion even_ap_bound141.py derives this list.
    for(int f:{3,4,6,8,10,12,16,20,24}){
        GF2 F(f);U n=F.n,q=F.q;vector<char>prim(q),idx(n,1);U rad=1;
        for(U p:fac(n)){rad*=p;for(U i=0;i<n;i+=p)idx[i]=0;}
        for(U i=0;i<n;i++)prim[F.ex[i]]=idx[i];
        vector<U>D;vector<char>ok(n);
        for(U j=0;j<rad;j++){
            U a=F.ex[j];auto allowed=[&](U i){return prim[a^F.ex[i]];};bool yes=false;
            for(U i=0;i<n;i++)if(allowed(i)&&allowed((i+1)%n)&&allowed((i+2)%n)){yes=true;break;}
            if(yes){fast++;continue;}
            D.clear();for(U i=0;i<n;i++){ok[i]=allowed(i);if(ok[i])D.push_back(i);}
            for(U s:D){for(U t:D)if(gcd((s>t?s-t:t-s),n)==1&&ok[(2*t+n-s)%n]){yes=true;break;}if(yes)break;}
            assert(yes);broader++;
        }
        sum+=rad;
    }
    assert(sum==5870341&&fast==5870338&&broader==3);
    cout<<"EVEN nonzero reps="<<sum<<" fast="<<fast<<" general="<<broader<<"\n";
}
int main(int argc,char**argv){
    if(argc!=2)throw runtime_error("Select odd or even");
    string mode=argv[1];if(mode=="odd")check_odd();else if(mode=="even")check_even();else throw runtime_error("unknown mode");
}
