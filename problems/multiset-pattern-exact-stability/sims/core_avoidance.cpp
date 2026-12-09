#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
static bool dec_rec(const vector<int>& v,int lo,int hi,int cap,int budget,int skip1=-1,int skip2=-1){
    if(budget<0)return false;
    int prev=-1;
    for(int i=lo;i<hi;i++){
        if(i==skip1||i==skip2||v[i]>=cap)continue;
        if(prev>=0&&v[prev]<v[i]){
            if(!budget)return false;
            if(skip1<0)return dec_rec(v,lo,hi,cap,budget-1,prev)||dec_rec(v,lo,hi,cap,budget-1,i);
            return dec_rec(v,lo,hi,cap,budget-1,skip1,prev)||dec_rec(v,lo,hi,cap,budget-1,skip1,i);
        }
        prev=i;
    }
    return true;
}
static bool has_dec(const vector<int>& v,int lo,int hi,int cap,int need){
    int budget=hi-lo-need;
    if(budget<0)return false;
    for(int i=lo;i<hi;i++)if(v[i]>=cap)--budget;
    assert(budget<=2);
    return dec_rec(v,lo,hi,cap,budget);
}
static int diff(const vector<int>& v){
    int n=v.size(), t=n-3;
    if(has_dec(v,1,n-1,v[n-1],t+1))return 0;
    int a=(has_dec(v,0,n-2,v[n-2],t+1)||has_dec(v,0,n-1,v[n-1],t+1))?1:0;
    int id[3]={},od[3]={};
    int suffix[3]={max(v[n-3],max(v[n-2],v[n-1])),max(v[n-2],v[n-1]),v[n-1]};
    for(int j=0;j<3;j++)for(int g=a;g<=j;g++)if(has_dec(v,g,t+j,suffix[j],t)){id[j]++;od[g]++;}
    int d=0;for(int j=0;j<3;j++)d+=id[j]*(id[j]-1)/2-od[j]*(od[j]-1)/2;
    return d;
}
static bool u_after_deletion(const vector<int>& v,int i,int j){
    int n=v.size(),last=n-1;
    while(last==i||last==j)--last;
    int cap=v[last],prev=cap;
    for(int x=0;x<last;x++)if(x!=i&&x!=j){if(v[x]>=prev)return false;prev=v[x];}
    return true;
}
static bool canonical(const vector<int>& v,int i,int j){
    for(int x=0;x<=i;x++)for(int y=x+1;y<(x==i?j:(int)v.size());y++)if(u_after_deletion(v,x,y))return false;
    return true;
}
static long long solve(int t){
    int n=t+3;vector<int> v(n),s(n-2);
    long long total=0,nonzero=0,cand=0;
    for(int a=1;a<=n;a++)for(int b=a+1;b<=n;b++){
        int last=n;while(last==a||last==b)--last;
        int k=0;for(int x=last-1;x>=1;x--)if(x!=a&&x!=b)s[k++]=x;
        assert(k==t);s[k]=last;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
            int z=0;for(int x=0;x<n;x++)if(x!=i&&x!=j)v[x]=s[z++];
            for(int orient=0;orient<2;orient++){
                v[i]=orient?b:a;v[j]=orient?a:b;
                int d=diff(v);cand++;
                if(d&&canonical(v,i,j)){total+=d;nonzero++;}
            }
        }
    }
    cout<<"t="<<t<<" candidates="<<cand<<" nonzero canonical="<<nonzero<<" signed sum="<<total<<endl;
    return total;
}
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):1,b=argc>2?atoi(argv[2]):39;for(int t=a;t<=b;t++)if(solve(t)!=-1)return 1;}
