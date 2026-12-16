#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <map>
#include <string>
using namespace std;
using U=__uint128_t;
U parse(string s){U x=0;for(char c:s){int v=c>='a'?c-'a'+10:c-'0';if(v<0||v>15)exit(2);x=x*16+v;}return x;}
bool closure(const vector<unsigned>&a,unsigned white,unsigned keep){
    while(white){
        unsigned blue=keep^white,forced=0;
        for(int v=0;v<(int)a.size();v++)if(blue>>v&1){
            unsigned w=a[v]&white;
            if(w && !(w&(w-1)))forced|=w;
        }
        if(!forced)return false;
        white&=~forced;
    }
    return true;
}
bool ge(const vector<unsigned>&a,unsigned keep,int t){
    for(unsigned w=keep;w;w=(w-1)&keep)
        if(__builtin_popcount(w)==t&&closure(a,w,keep))return true;
    return t==0;
}
bool connected(const vector<unsigned>&a){
    unsigned s=1,full=(1u<<a.size())-1;
    for(;;){
        unsigned next=s;
        for(int v=0;v<(int)a.size();v++)if(s>>v&1)next|=a[v];
        if(next==s)return s==full;
        s=next;
    }
}
int main(int argc,char**argv){
    if(argc!=3)return 2;int n=atoi(argv[1]),t=atoi(argv[2]);
    if(n<1||n>16||t<0||t>=n)return 2;
    unsigned full=(1u<<n)-1;
    string s;int cnt=0,cc=0;map<int,long long> hist;
    while(cin>>s){
        U m=parse(s);vector<unsigned>a(n);int b=0;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if(m>>b&1){a[i]|=1u<<j;a[j]|=1u<<i;}
        if(!ge(a,full,t)||ge(a,full,t+1)){cerr<<"representative fail "<<s<<"\n";return 1;}
        cnt++;cc+=connected(a);
        for(int v=0;v<n;v++){
            unsigned keep=full^(1u<<v);int val=t;
            while(val>=0&&!ge(a,keep,val))val--;
            if(val>=t){cerr<<"deletion fail "<<s<<" "<<v<<"\n";return 1;}
            hist[val]++;
        }
    }
    cout<<"n="<<n<<" classes="<<cnt<<" connected="<<cc<<" deletion histogram:";
    for(auto [k,v]:hist)cout<<" "<<k<<":"<<v;
    cout<<"\n";
}
