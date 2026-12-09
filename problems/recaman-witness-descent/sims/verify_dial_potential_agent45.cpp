// Exact potential certificate for the 7/5 witness-descent bound.
// g++ -O3 -std=c++17 verify_dial_potential_agent45.cpp -o dial
// ./dial chronological_cuts_agent45.txt
#include <algorithm>
#include <cassert>
#include <deque>
#include <fstream>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
struct S { int d,w; bool good() const { return w==d+1; } };
int main(int argc,char**argv){
    assert(argc==2); constexpr int C=6, num=7, den=5;
    vector<S>A;
    for(int d=0;d<=C;d++) for(int w=0;w<=d+1;w++) A.push_back({d,w});
    int n=A.size(),pw[6]={1};
    for(int i=1;i<=5;i++) pw[i]=pw[i-1]*n;
    int m=pw[4];
    vector<vector<char>> forb(6);
    for(int k=3;k<=5;k++) forb[k].resize(pw[k]);
    ifstream in(argv[1]); assert(in);
    int l,nc=0;
    while(in>>l){
        assert(3<=l&&l<=5);
        vector<int>d(l),w(l);
        for(int&x:d) assert(bool(in>>x));
        for(int&x:w) assert(bool(in>>x));
        for(int i=0;i<l;i++) assert(0<=d[i]&&d[i]<C&&0<=w[i]&&w[i]<=d[i]+1);
        assert(w[0]==0&&w[1]==0);
        function<void(int,int)> build=[&](int i,int code){
            if(i==l){forb[l][code]=1;return;}
            for(int j=0;j<n;j++) if(A[j].d==d[i]&&A[j].w>=w[i]) build(i+1,code*n+j);
        }; build(0,0);nc++;
    }
    assert(nc==15);
    auto edges=[&](int i,auto emit){
        S a=A[i/pw[3]],b=A[i/pw[2]%n],c=A[i/n%n],d=A[i%n];
        for(int j=0;j<n;j++){
            S e=A[j];
            if(e.w&&c.d==0)continue; // A: any witness needs lower descent
            if(e.w>=2&&c.d==1&&b.d==0)continue; // B: unique dip must be deep
            if(e.w>=2&&c.d==1&&d.w>=2&&b.d==1&&c.good()&&a.d==1)continue; // C: nested dips
            if(e.good()&&c.d==1&&d.d<min(C,3*e.d))continue; // D: start-label width
            if(e.good()&&c.d==1&&e.d>0&&d.good()&&b.d<2)continue; // E: two deep descents
            if(d.d==0&&c.d<C&&e.w>c.d)continue; // F: no return to witness-start height
            if(c.d==1&&b.d==1&&a.d==0&&e.w>2)continue; // G: area at most 4
            int code=i*n+j;
            if(forb[3][code%pw[3]]||forb[4][code%pw[4]]||forb[5][code])continue;
            emit(code%m,den*e.w-num*e.d);
        }
    };
    vector<int> h(m); vector<char> queued(m,1); deque<int> q;
    for(int i=0;i<m;i++)q.push_back(i);
    long long relax=0;
    while(!q.empty()){
        int i=q.front();q.pop_front();queued[i]=0;
        edges(i,[&](int k,int w){
            if(h[k]<h[i]+w){
                h[k]=h[i]+w;
                ++relax;assert(relax<=100000000&&h[k]<=1000000);
                if(!queued[k]){q.push_back(k);queued[k]=1;}
            }
        });
    }
    long long ec=0;
    for(int i=0;i<m;i++)edges(i,[&](int k,int w){assert(h[k]>=h[i]+w);++ec;});
    assert(m==1500625&&ec==48902960);
    cout<<"VERIFIED "<<num<<"/"<<den<<"; states="<<m<<" edges="<<ec
        <<" maxh="<<*max_element(h.begin(),h.end())<<" relax="<<relax<<"\n";
}
