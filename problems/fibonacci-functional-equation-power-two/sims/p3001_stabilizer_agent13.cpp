// p=3001: labeled mask multiplicity and exclusion of scalar-fixed full covers.
// Compile this file in sims/ alongside mixed_packing_agent13.cpp.
#define main packing_original_main
#include "mixed_packing_agent13.cpp"
#undef main
#include <map>

Instance build_quotient(int q){
    const int p=3001;
    assert(q==1||q==2||q==3||q==5);
    for(int i=2;i*i<=p;i++)assert(p%i);
    vector<int> roots;
    for(int x=1;x<p;x++)if((x*x-x-1)%p==0)roots.push_back(x);
    assert((roots==vector<int>{123,2879}));
    int a=roots[0],b=roots[1],L=100;
    auto A=powers(a,p),B=powers(b,p),G=powers(14,p);
    auto H=powers(a*modpow(b,p-2,p)%p,p),K=powers(modpow(a,25,p),p);
    int d=H.size(),N=750/q;
    assert(A.size()==100&&B.size()==100&&G.size()==3000&&d==25&&K.size()==4);
    vector<int> logg(p,-1);for(int i=0;i<3000;i++)logg[G[i]]=i;
    auto [ratios,unused]=cosets(H,p);
    assert(ratios.size()==120);
    set<vector<int>> base_set;
    map<Mask,int> labeled;
    int good_ratios=0;
    for(int r:ratios){
        vector<int> xs;
        set<int> seen;
        for(int t=0;t<d;t++){
            int x=(A[t]+r*B[t])%p;
            if(x==0||!seen.insert(logg[x]%N).second)break;
            xs.push_back(logg[x]%N);
        }
        if((int)xs.size()!=d)continue;
        ++good_ratios;
        if(q==1)for(int s=0;s<N;s++){
            Mask m{};
            for(int x:xs){int j=(x+s)%N;m[j/64]|=U(1)<<(j%64);}
            ++labeled[m];
        }
        vector<int> key(d,N);
        for(int x:xs){
            vector<int> v;
            for(int y:xs)v.push_back((y-x+N)%N);
            sort(v.begin(),v.end());key=min(key,v);
        }
        base_set.insert(key);
    }
    int good=base_set.size();
    assert(good==(q==1?49:q==2?34:q==3?18:17));
    set<Mask> masks,anchors;
    for(auto &base:base_set)for(int s=0;s<N;s++){
        Mask m{};
        for(int x:base){int j=(x+s)%N;m[j/64]|=U(1)<<(j%64);}
        assert(masks.insert(m).second);
        if(s==0)anchors.insert(m);
    }
    assert(masks.size()==size_t(N*good)&&anchors.size()==size_t(good));
    if(q==1){
        assert(good_ratios==98&&labeled.size()==36750);
        for(auto &[m,n]:labeled)assert(n==2&&masks.count(m));
        cout<<"PASS full 36750 distinct masks, each with two labeled cycles"<<endl;
    }
    return {p,d,L,N,30/q,int(masks.size()),good,vector<Mask>(masks.begin(),masks.end()),vector<Mask>(anchors.begin(),anchors.end())};
}
int main(int argc,char**argv){
    assert(argc>=2);
    int q=atoi(argv[1]);auto I=build_quotient(q);
    cout<<"q="<<q<<" N="<<I.N<<" masks="<<I.masks.size()<<" anchors="<<I.anchors.size()<<" required="<<I.need<<endl;
    if(q==1)return 0;
    if(q==2)verify<64>(I,0,I.anchors.size());else verify<16>(I,0,I.anchors.size());
    return 0;
}
