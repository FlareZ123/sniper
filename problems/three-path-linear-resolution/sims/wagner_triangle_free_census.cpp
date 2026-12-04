#include<bits/stdc++.h>
using namespace std;
int a[16], N; vector<int> types;
long long cnt[16], noC[16], noV[16], nonlin[16];
int pop(int x){return __builtin_popcount((unsigned)x);}
bool path(int m){
    int e=0; for(int x=m;x;x&=x-1)e+=pop(a[__builtin_ctz((unsigned)x)]&m);
    return e==4;
}
bool cycle(int m){
    for(int x=m;x;x&=x-1)if(pop(a[__builtin_ctz((unsigned)x)]&m)!=2)return false;
    int r=m&-m, old=0;
    while(r!=old){old=r;for(int x=r;x;x&=x-1)r|=a[__builtin_ctz((unsigned)x)]&m;}
    return r==m;
}
bool good(int n,int v){
    int m=((1<<n)-1)&~(a[v]|(1<<v));
    for(int x=m;x;x&=x-1)if(pop(a[__builtin_ctz((unsigned)x)]&m)>1)return false;
    return true;
}
bool valid(int n){
    int v=n-1, prev=(1<<v)-1;
    for(int s=prev;s;s=(s-1)&prev){
        int k=pop(s);
        if(k==2&&path(s|(1<<v))){
            int t=prev&~s;
            for(int x=s|(1<<v);x;x&=x-1)t&=~a[__builtin_ctz((unsigned)x)];
            for(int x=t;x;x&=x-1)if(pop(a[__builtin_ctz((unsigned)x)]&t)>1)return false;
        }
        if((k==5||k==6)&&cycle(s|(1<<v)))return false;
    }
    return true;
}
void dump(int n){
    cerr<<"witness "<<n<<" ";for(int i=0;i<n;i++)cerr<<a[i]<<" ";cerr<<endl;
}
bool nonlinear(int n,int mask){
    vector<vector<int>> faces(n+1);int idx[1<<16];
    for(int m=mask;m;m=(m-1)&mask){
        bool ok=true;
        for(int x=m;x;x&=x-1)if(pop(a[__builtin_ctz((unsigned)x)]&m)>1){ok=false;break;}
        if(ok){int k=pop(m);idx[m]=faces[k].size();faces[k].push_back(m);}
    }
    int rank[18]={};
    for(int k=3;k<=n;k++){
        int rows=faces[k-1].size(), w=(rows+63)/64;
        vector<vector<unsigned long long>> basis(rows);
        for(int m:faces[k]){
            vector<unsigned long long> z(w);
            for(int x=m;x;x&=x-1){int i=idx[m^(x&-x)];z[i/64]|=1ull<<(i%64);}
            for(int i=w-1;i>=0;i--)while(z[i]){
                int j=64*i+63-__builtin_clzll(z[i]);
                if(basis[j].empty()){basis[j]=move(z);rank[k]++;goto next;}
                for(int l=0;l<=i;l++)z[l]^=basis[j][l];
            }
            next:;
        }
    }
    for(int k=3;k<=n;k++)if((int)faces[k].size()>rank[k]+rank[k+1])return true;
    return false;
}
void rec(int n,int minT){
    cnt[n]++;
    if(nonlinear(n,(1<<n)-1)){
        nonlin[n]++;bool minimal=true;int full=(1<<n)-1;
        for(int m=(full-1)&full;m;m=(m-1)&full)
            if(pop(m)>=8&&nonlinear(n,m)){minimal=false;break;}
        if(minimal){cout<<"MIN "<<n;for(int i=0;i<n;i++)cout<<" "<<a[i];cout<<"\n";}
    }
    bool c=false,v=false;
    for(int i=0;i<n;i++)if(good(n,i)){v=true;if(i<5)c=true;}
    if(!c){if(noC[n]++==0)dump(n);}
    if(!v){if(noV[n]++==0){cerr<<"NO V ";dump(n);}}
    if(n==N)return;
    for(int ti=minT;ti<(int)types.size();ti++){
        int t=types[ti], opt=0;
        for(int i=5;i<n;i++)if(!(a[i]&t))opt|=1<<i;
        for(int s=opt;;s=(s-1)&opt){
            bool ind=true;
            for(int x=s;x;x&=x-1)if(a[__builtin_ctz((unsigned)x)]&s){ind=false;break;}
            if(ind){
                a[n]=t|s;
                for(int x=a[n];x;x&=x-1)a[__builtin_ctz((unsigned)x)]|=1<<n;
                if(valid(n+1))rec(n+1,ti);
                for(int x=a[n];x;x&=x-1)a[__builtin_ctz((unsigned)x)]&=~(1<<n);
                a[n]=0;
            }
            if(!s)break;
        }
    }
}
int main(int argc,char**argv){
    if(argc!=2){cerr<<"usage: census N (5 <= N <= 11)\n";return 2;}
    N=atoi(argv[1]);if(N<5||N>11)return 2;
    for(int i=0;i<5;i++)a[i]=(1<<((i+1)%5))|(1<<((i+4)%5));
    for(int i=0;i<32;i++){
        bool ok=true;for(int j=0;j<5;j++)if((i>>j&1)&&(a[j]&i))ok=false;
        if(ok)types.push_back(i);
    }
    rec(5,0);
    for(int i=5;i<=N;i++)cout<<i<<" "<<cnt[i]<<" "<<noC[i]<<" "<<noV[i]<<" "<<nonlin[i]<<"\n";
}
