// Exact census, d<=43, all two nonredundant same-direction cross-generators.
// g++ -O3 -std=c++17 width2-two-generator-census-agent16.cpp -o census
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using I=__int128_t;
U B[64][64]; I C[44][44],den[44];
I gcd128(I a,I b){while(b){I c=a%b;a=b;b=c;}return a;}
string str(I x){if(!x)return "0";bool s=x<0;if(s)x=-x;string a;while(x){a+=char('0'+x%10);x/=10;}if(s)a+='-';reverse(a.begin(),a.end());return a;}
using DP=array<array<U,32>,64>;
void row(DP& p,int i,int n,int l){
    array<U,32> prev={};prev[0]=1;
    for(int j=1;j<=n;j++){
        auto old=p[j];int K=min(i,j);
        if(j>l)for(int k=1;k<=K;k++)p[j][k]=old[k]+p[j-1][k]-prev[k]+prev[k-1];
        else for(int k=1;k<=K;k++)p[j][k]=old[k]+p[j-1][k]-prev[k];
        prev=old;
    }
}
I score(DP const&p,int m,int n){
    I z=0;int d=m+n;
    for(int k=1;k<=min(m,n);k++)z+=C[d][k]*I(B[m][k]*B[n][k]-p[n][k]);
    return z;
}
int main(){
    for(int n=0;n<64;n++){
        B[n][0]=1;for(int k=1;k<=n;k++)B[n][k]=B[n-1][k-1]+B[n-1][k];
    }
    for(int d=2;d<=43;d++){
        I L=1;for(int s=0;s<=d/2;s++)L=L/gcd128(L,B[d-1][s])*B[d-1][s];
        den[d]=L;for(int s=1;s<=d/2;s++)C[d][s]=(s%2?1:-1)*L/B[d-1][s];
    }
    long long below=0;
    for(int d=2;d<=43;d++){
        I best=den[d];long long ct=0,neg=0;int bm=0,b0=0,b1=0,b2=0,bmid=0;
        for(int m=2;m<=d/2;m++){
            int n=d-m;
            for(int l=1;l<n;l++)for(int free=0;free<=m-2;free++){
                DP p={};
                for(int j=0;j<=n;j++)for(int k=0;k<=min(j,free);k++)p[j][k]=B[free][k]*B[j][k];
                for(int mid=free+1;mid<m;mid++){
                    row(p,mid,n,l);
                    for(int h=l+1;h<=n;h++){
                        DP q=p;for(int i=mid+1;i<=m;i++)row(q,i,n,h);
                        I z=score(q,m,n);ct++;if(z<0)neg++;
                        if(z<best){best=z;bm=m;b0=free;bmid=mid;b1=l;b2=h;}
                    }
                }
            }
        }
        cout<<"d="<<d<<" tested="<<ct<<" neg="<<neg<<" best="<<str(best)<<"/"<<str(den[d])
            <<" m="<<bm<<" n="<<d-bm<<" free="<<b0<<" mid="<<bmid<<" l="<<b1<<" h="<<b2<<endl;
        if(d<=42){assert(neg==0);below+=ct;}
        else assert(ct==543004&&neg==15);
    }
    assert(below==3631243);
}
