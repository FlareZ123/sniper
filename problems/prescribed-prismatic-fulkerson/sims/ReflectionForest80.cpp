// Exact unsigned one-singleton-pair reflection criterion.
// A support W is a common union of physically matched consecutive pairs.
// The two half-order matchings on W-x (starting after its first element)
// must form a single path.  This implies a cover for every sign pattern.
#include <algorithm>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;

bool physical(Mask W){
    while(W){
        int i=countr_zero(W);
        if(!(W&(2u<<i)))return false;
        W^=3u<<i;
    }
    return true;
}
bool phase(Mask V){
    while(V){
        int i=countr_zero(V);V&=V-1;
        if(!V)return true;
        int j=countr_zero(V);V&=V-1;
        if(((j-i)&1)==0)return false;
    }
    return false;
}
int main(int argc,char**argv){
    int m=argc>1?atoi(argv[1]):9;
    int limit=argc>2?atoi(argv[2]):m;
    uint64_t cap=argc>3?stoull(argv[3]):0;
    assert(m>=2&&m<25);Mask all=(1u<<m)-1;
    vector<Mask>supports;
    for(Mask W=1;W<=all;W++)
        if(popcount(W)<=limit&&physical(W))supports.push_back(W);
    sort(supports.begin(),supports.end(),[](Mask a,Mask b){return popcount(a)<popcount(b);});
    vector<int>B(m);iota(B.begin(),B.end(),0);
    uint64_t counts[25]={},bad=0,total=0,last=0;
    auto start=chrono::steady_clock::now();
    do{
        ++total;int pos[25];for(int i=0;i<m;i++)pos[B[i]]=i;
        int answer=0;
        for(Mask W:supports){
            Mask BW=0;
            for(Mask p=W;p;p&=p-1)BW|=1u<<pos[countr_zero(p)];
            if(!physical(BW))continue;
            if(popcount(W)==2){answer=2;break;}
            for(Mask p=W;p;p&=p-1){
                int x=countr_zero(p);Mask V=W^(1u<<x),BV=BW^(1u<<pos[x]);
                if(!phase(V)||!phase(BV))continue;
                int r[25],b[25];fill(r,r+m,-1);fill(b,b+m,-1);
                // Discard the first vertex, then pair consecutive vertices.
                Mask t=V&(V-1);
                while(t){int a=countr_zero(t);t&=t-1;int c=countr_zero(t);t&=t-1;r[a]=c;r[c]=a;}
                t=BV&(BV-1);
                while(t){int a=B[countr_zero(t)];t&=t-1;int c=B[countr_zero(t)];t&=t-1;b[a]=c;b[c]=a;}
                // Start at the unmatched red endpoint.  The alternating
                // component is a path, even if the blue endpoint coincides.
                int cur=countr_zero(V),count=1;bool red=false;
                while(true){
                    int next=red?r[cur]:b[cur];if(next<0)break;
                    cur=next;count++;red=!red;if(count>m)abort();
                }
                if(count==popcount(V)){answer=popcount(W);break;}
            }
            if(answer)break;
        }
        if(answer)counts[answer]++;
        else{
            bad++;
            if(bad<=20){cerr<<"BAD ";for(int x:B)cerr<<x+1<<",";cerr<<"\n";}
        }
        if(cap&&total>=cap)break;
        if(total-last>=10000000){last=total;cerr<<"progress "<<total<<" bad "<<bad<<"\n";}
    }while(next_permutation(B.begin(),B.end()));
    cout<<"m="<<m<<" total="<<total<<" bad="<<bad<<" counts ";
    for(int i=2;i<=m;i+=2)if(counts[i])cout<<i<<":"<<counts[i]<<" ";
    cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
    return bad?1:0;
}
