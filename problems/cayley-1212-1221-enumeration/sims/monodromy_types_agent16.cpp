// Aggregate ordered avoiding split skeletons by chamber parameters.
// Build: g++ -O3 -std=c++17 monodromy_types_agent16.cpp -o /tmp/types16
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int M=18;
int h,L,ct[M],at[M][M],w[M],lo[M],hi[M];
map<vector<int>,uint64_t> T;
void visit(int n,int miss){
    if(n==L){
        if(miss)return;
        int f=0,nn[M+1]={},e[M]={};
        for(int t=0;t<L;t++){
            bool ok=true;
            for(int i=0;i<w[t];i++)if(lo[i]<t&&t<hi[i]){ok=false;break;}
            f+=ok;
        }
        for(int g=0;g<=L;g++){
            int i=0;
            while(i<h&&!(lo[i]<g&&g<=hi[i]))i++;
            nn[i]++;
            if(g&&g<L&&w[g-1]==w[g])e[i]++;
        }
        vector<int> key{h,f,nn[h]};
        for(int i=0;i<h;i++){key.push_back(e[i]);key.push_back(nn[i]);}
        T[key]++;return;
    }
    for(int b=0;b<h;b++){
        if(ct[b]){
            bool good=true;
            for(int j=b+1;j<h;j++)if(ct[j]-at[b][j]>=2){good=false;break;}
            if(!good)continue;
        }else{
            for(int j=b+1;j<h;j++)at[b][j]=ct[j];
            lo[b]=n;
        }
        int nm=miss-(ct[b]<2);
        if(n+1+nm>L)continue;
        int oldhi=hi[b];hi[b]=n;w[n]=b;++ct[b];
        visit(n+1,nm);
        --ct[b];hi[b]=oldhi;
    }
}
int main(int argc,char**argv){
    int s=argc>1?stoi(argv[1]):5;
    if(s<1||s>8)return 2;
    for(h=1;h<=s;h++){L=h+s;visit(0,2*h);}
    for(auto& [key,v]:T){for(auto x:key)cout<<x<<' ';cout<<v<<'\n';}
}
