// Exact independent strip-packing dynamic program; no periodic dual used.
#include <bits/stdc++.h>
using namespace std;
struct T{int a,b,e;};
vector<T> types(int m,int r){
    vector<T> v;
    for(int a=1;a<m;a++)for(int b=a;b<m;b++){
        int lo=(a-1)*b+1,hi=min(a*b,m-2);
        if(a==1)lo=b,hi=b;
        if(lo>hi||hi>m-2)continue;
        int emax=0;
        for(int e=lo;e<=hi;e++){
            int q=e/b,p=e%b;
            int F=q*b*b+p*p+b*q*q+2*q*p+p;
            if(2*m*e-F<r)emax=e;else break;
        }
        if(emax){v.push_back({a,b,emax});if(a!=b)v.push_back({b,a,emax});}
    }
    return v;
}
int p2(int m,int r){
    auto v=types(m,r);int w=m+1;vector<int>d(w*w);
    for(int i=1;i<=m;i++)for(int j=1;j<=m;j++){
        int z=i*w+j;d[z]=max(d[z-1],d[z-w]);
        for(auto t:v)if(t.a<=i&&t.b<=j)
            d[z]=max(d[z],d[z-t.a*w-t.b]+t.e);
    }
    return d.back();
}
int solve(int m){
    int l=2*m-2,h=m*(m-1);
    while(l<h){int r=(l+h+1)/2;if(r+p2(m,r)<=m*m)l=r;else h=r-1;}
    return l;
}
int formula(int m){
    if(m<8){const int a[]={0,0,2,3,5,7,9,11};return a[m];}
    int k=1;while(2*(k+1)*(k+1)<=m)++k;
    int r=m-2*k*k,L=2*k+1,b=k*(k+1);
    if(r<=k)return 2*k*k*k+r*r;
    if(r<=2*k){int q=r-k,t=(k+q)/2;return L*k*k+2*q*t;}
    if(r<=3*k+1){int q=r-2*k,t=q/2;return L*b+max(q*(q-1),(2*q-1)*t);}
    int q=r-3*k-1,t=(k+1+q)/2;
    return max((L+1)*b+2*q*t,L*(b+t)+q*q);
}
int main(int argc,char**argv){
    int hi=argc>1?atoi(argv[1]):120;
    for(int m=2;m<=hi;m++){
        int d=m*m-solve(m);assert(d==formula(m));
        cout<<m<<" "<<d<<"\n";
    }
    cerr<<"Exact square comparisons: "<<hi-1<<"\n";
}
