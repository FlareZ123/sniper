// Exact bounded row-separated one-b search; compile g++ -O3 -std=c++17.
// ./a.out 25 checks 2^24 initial sets, all costs integral.
// Restrict 2 <= K <= 25 to bound runtime and integer widths.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t; using L=long long;
int K; vector<L>w; U D;
unordered_map<U,L> cache;
L opt(U m){
    if(!m)return 0;
    auto it=cache.find(m); if(it!=cache.end())return it->second;
    int i=__builtin_ctz(m); U rest=m&~(1u<<i);
    L a=opt(rest),b=w[i]+opt(rest&~(D<<i));
    return cache[m]=max(a,b);
}
int main(int argc,char**argv){
    K=argc>1?atoi(argv[1]):25;
    if(K<2||K>25)return 2;
    w.resize(K); L a=1; for(int i=1;i<K;i++)a*=3;
    for(int i=0;i<K;i++){w[i]=a;if(i<K-1)a=a/3*2;}
    L baseline=accumulate(w.begin(),w.end(),0LL);
    unordered_map<U,vector<L>> data; unsigned n=1u<<K; L checked=0;
    for(U I=1;I<n;I+=2){
        D=0; for(U tmp=I;tmp;tmp&=tmp-1){int i=__builtin_ctz(tmp);D|=(I>>i)&~1u;}
        auto it=data.find(D);
        if(it==data.end()){
            cache.clear();vector<L> v(K);
            for(int i=0;i<K;i++)v[i]=opt((1u<<(K-i))-1);
            it=data.emplace(D,move(v)).first;
        }
        L s=0;
        for(U tmp=I;tmp;tmp&=tmp-1){
            int i=__builtin_ctz(tmp); L b=it->second[i];
            for(int j=0;j<i;j++){assert(b%3==0);b=b/3*2;}
            s+=b;
        }
        if(s>baseline){
            cout<<"FOUND K="<<K<<" I="<<I<<" D="<<D<<" diff="<<s-baseline<<endl;
            cache.clear();
            for(U t=I;t;t&=t-1){
                int i=__builtin_ctz(t);cout<<"row "<<i<<":";
                U m=(1u<<(K-i))-1;
                while(m){
                    int j=__builtin_ctz(m); U rest=m&~(1u<<j);
                    if(w[j]+opt(rest&~(D<<j))>=opt(rest)){cout<<" "<<j;m=rest&~(D<<j);}
                    else m=rest;
                }
                cout<<endl;
            }
            return 1;
        }
        ++checked;
    }
    cout<<"none K="<<K<<" checked="<<checked<<" D="<<data.size()<<endl;
}
