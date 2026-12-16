#include <boost/multiprecision/cpp_int.hpp>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
using boost::multiprecision::cpp_int;

pair<vector<cpp_int>,vector<cpp_int>> counts(int N,int m){
    vector<cpp_int> F(N+1),t(N+1);
    F[0]=1;
    vector<vector<cpp_int>> P(m+1,vector<cpp_int>(N+1));
    P[0][0]=1;
    for(int n=1;n<=N;++n){
        for(int r=0;r<=m;++r)t[n]+=P[r][n-1];
        // Multiply the ordinary forest series by (1-x^n)^(-t[n]).
        vector<cpp_int> b(N/n+1);b[0]=1;
        for(int j=1;j<=N/n;++j){
            cpp_int num=b[j-1]*(t[n]+j-1);
            assert(num%j==0);b[j]=num/j;
        }
        for(int w=N-n;w>=0;--w){
            if(F[w]==0)continue;
            for(int j=1;w+n*j<=N;++j)F[w+n*j]+=F[w]*b[j];
        }
        // F[n] is now the final number of forest types of weight n.
        // Multiply bivariate root-slot series by (1-y*x^n)^(-F[n]).
        int J=min(m,N/n);
        vector<cpp_int> a(J+1);a[0]=1;
        for(int j=1;j<=J;++j){
            cpp_int num=a[j-1]*(F[n]+j-1);
            assert(num%j==0);a[j]=num/j;
        }
        for(int r=m-1;r>=0;--r){
            for(int w=N-n;w>=r;--w){
                if(P[r][w]==0)continue;
                int J2=min(m-r,(N-w)/n);
                for(int j=1;j<=J2;++j)P[r+j][w+n*j]+=P[r][w]*a[j];
            }
        }
    }
    return {F,t};
}

int main(){
    int checks=0;cpp_int worst=-1;
    for(int m=3;m<=98;++m){
        auto [f,t]=counts(99,m);
        assert(f[0]==1&&f[1]==1&&f[2]==2&&f[3]==5);
        for(int n=1;n<=99;++n)assert(t[n]<3*f[n-1]);
        for(int n=12;n<=99;++n){
            cpp_int gap=t[n]-2*f[n-1];
            assert(gap>0);++checks;
            if(worst<0||gap<worst)worst=gap;
        }
        if(m==3)assert(t[11]-2*f[10]==-5);
        if(m==3||m==4||m==10||m==20||m==40||m==60||m==80||m==98)
           cout<<m<<" "<<t[11]-2*f[10]<<" "<<t[12]-2*f[11]<<endl;
    }
    assert(checks==8448&&worst==1192);
    cout<<"PASS independent product-series certificate "<<checks<<" minimum gap "<<worst<<endl;
}
