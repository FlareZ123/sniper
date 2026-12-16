// Diagnostic only: random F_q-rational P4 sections of Gr(2,5).
// q is prime. All projective points of each sampled P4 are enumerated.
// The global family of P4s is sampled, not exhaustively enumerated.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Vec=array<int,10>;
uint32_t rngstate=0x5eeda775;
uint32_t rng(){rngstate^=rngstate<<13;rngstate^=rngstate>>17;rngstate^=rngstate<<5;return rngstate;}
int Q;
int mod(int x){x%=Q;return x<0?x+Q:x;}
int inv(int x){for(int y=1;y<Q;++y)if(x*y%Q==1)return y;abort();}
int idx[5][5];
bool decomposable(const Vec&v){
    for(int skip=0;skip<5;++skip){
        int a[4],n=0;for(int j=0;j<5;++j)if(j!=skip)a[n++]=j;
        int x=v[idx[a[0]][a[1]]]*v[idx[a[2]][a[3]]]
             -v[idx[a[0]][a[2]]]*v[idx[a[1]][a[3]]]
             +v[idx[a[0]][a[3]]]*v[idx[a[1]][a[2]]];
        if(mod(x))return false;
    }
    return true;
}
int rank5(array<Vec,5> a){
    int r=0;
    for(int col=0;col<10&&r<5;++col){
        int k=r;while(k<5&&!a[k][col])++k;if(k==5)continue;
        swap(a[k],a[r]);int z=inv(a[r][col]);
        for(int j=col;j<10;++j)a[r][j]=a[r][j]*z%Q;
        for(int h=0;h<5;++h)if(h!=r&&a[h][col]){
            z=a[h][col];for(int j=col;j<10;++j)a[h][j]=mod(a[h][j]-z*a[r][j]);
        }
        ++r;
    }
    return r;
}
int main(int argc,char**argv){
    Q=argc>1?atoi(argv[1]):5;
    int samples=argc>2?atoi(argv[2]):1000;
    for(int a=0;a<5;++a)for(int b=a+1;b<5;++b){int z=0;for(int i=0;i<a;++i)z+=4-i;idx[a][b]=z+b-a-1;}
    vector<array<int,5>> projective;
    for(int lead=0;lead<5;++lead){
        int count=1;for(int j=lead+1;j<5;++j)count*=Q;
        for(int v=0;v<count;++v){
            array<int,5>x{};x[lead]=1;int n=v;
            for(int j=lead+1;j<5;++j){x[j]=n%Q;n/=Q;}
            projective.push_back(x);
        }
    }
    int linefree=0,violations=0,rankretries=0;
    map<int,int> histogram;
    for(int sample=0;sample<samples;++sample){
        array<Vec,5>A;
        do{for(auto&r:A)for(auto&x:r)x=rng()%Q;if(rank5(A)==5)break;++rankretries;}while(true);
        vector<Vec> points;
        for(auto c:projective){
            Vec v{};
            for(int j=0;j<10;++j){int sum=0;for(int k=0;k<5;++k)sum+=c[k]*A[k][j];v[j]=sum%Q;}
            if(decomposable(v))points.push_back(v);
        }
        bool hasline=false;
        for(size_t i=0;i<points.size()&&!hasline;++i)for(size_t j=0;j<i;++j){
            Vec sum;for(int k=0;k<10;++k)sum[k]=(points[i][k]+points[j][k])%Q;
            if(decomposable(sum)){hasline=true;break;}
        }
        if(!hasline){
            ++linefree;int s=points.size();++histogram[s];
            if(s>2*Q+2&&s<Q*Q+1)++violations;
        }
    }
    cout<<"{\"q\":"<<Q<<",\"sampled_four_planes\":"<<samples
        <<",\"projective_points_per_plane\":"<<projective.size()
        <<",\"line_free_samples\":"<<linefree<<",\"gap_violations\":"<<violations
        <<",\"rank_retries\":"<<rankretries
        <<",\"seed\":\"0x5eeda775\",\"generator\":\"xorshift32(13,17,5)\",\"line_free_histogram\":{";
    bool comma=false;for(auto[k,v]:histogram){if(comma)cout<<",";comma=true;cout<<"\""<<k<<"\":"<<v;}
    cout<<"}}\n";
    return violations?1:0;
}
