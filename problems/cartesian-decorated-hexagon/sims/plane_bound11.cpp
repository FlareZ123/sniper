// Exhaustive certificate for the local inequality used to force decorated C6
// in every 2-coloring of K5^11. Standard C++17; no solver dependencies.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
using namespace std;
using Mask=uint32_t;
array<int,5> row{}, col{}, rm{}, cm{}, dm{};
array<Mask,25> adj{};
array<array<Mask,25>,25> witness{};
array<int,6> path{};
long long tested=0, violations=0, certified=0;
int pop(Mask a){return __builtin_popcount(a);}
int take(Mask& a){int b=__builtin_ctz(a);a&=a-1;return b;}
bool representatives(int i, Mask used){
    if(i==6)return true;
    Mask choices=witness[path[i]][path[(i+1)%6]] & ~used;
    while(choices){int x=take(choices);if(representatives(i+1,used|(Mask(1)<<x)))return true;}
    return false;
}
bool cycle(int k, int start, Mask used){
    if(k==6){
        if(path[1]>path[5]||!(adj[path[5]]>>start&1))return false;
        return representatives(0,used);
    }
    Mask choices=adj[path[k-1]]&~used&~((Mask(1)<<(start+1))-1);
    while(choices){int x=take(choices);path[k]=x;if(cycle(k+1,start,used|(Mask(1)<<x)))return true;}
    return false;
}
void add_line(Mask majority){
    Mask a=majority;
    while(a){int x=take(a);Mask b=majority&~(Mask(1)<<x);adj[x]|=b;
        while(b){int y=take(b);witness[x][y]=majority&~((Mask(1)<<x)|(Mask(1)<<y));}
    }
}
bool decorated(){
    adj.fill(0);
    for(int i=0;i<5;i++){
        Mask a=0,b=0;
        for(int j=0;j<5;j++){
            if((row[i]>>j&1)==rm[i])a|=Mask(1)<<(5*i+j);
            if((col[i]>>j&1)==cm[i])b|=Mask(1)<<(5*j+i);
        }
        add_line(a);add_line(b);
    }
    for(int x=0;x<25;x++){path[0]=x;if(cycle(1,x,Mask(1)<<x))return true;}
    return false;
}
void plane(){
    tested++;col.fill(0);
    int m=0,k4=0,k5=0;
    for(int i=0;i<5;i++)for(int j=0;j<5;j++)col[j]|=(row[i]>>j&1)<<i;
    for(int i=0;i<5;i++){
        rm[i]=pop(row[i])>=3;cm[i]=pop(col[i])>=3;
        for(int a:{row[i],col[i]}){int t=max(pop(a),5-pop(a));k4+=(t==4);k5+=(t==5);}
    }
    for(int i=0;i<5;i++){
        dm[i]=0;for(int j=0;j<5;j++)if(rm[i]==cm[j]&&rm[i]==(row[i]>>j&1))dm[i]|=1<<j;
        m+=pop(dm[i]);
    }
    array<Mask,25> charged{};
    auto mark=[&](int a,int b){if(a>b)swap(a,b);charged[a]|=Mask(1)<<b;};
    for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
        int both=dm[i]&dm[j];
        for(int a=0;a<5;a++)if(both>>a&1)for(int b=a+1;b<5;b++)if(both>>b&1){
            int x=5*i+a,y=5*i+b,z=5*j+a,w=5*j+b;
            mark(x,y);mark(x,z);mark(z,w);mark(y,w);
        }
    }
    int E=0;for(Mask a:charged)E+=pop(a);
    if(125*m-70*E-54*k4-101*k5<=845)return;
    violations++;
    if(!decorated()){
        cerr<<"COUNTEREXAMPLE ";for(int a:row)cerr<<a<<' ';
        cerr<<" m="<<m<<" E="<<E<<" k4="<<k4<<" k5="<<k5<<'\n';exit(1);
    }
    certified++;
}
void enumerate(int i,int low){
    if(i==5){plane();return;}
    for(int a=low;a<32;a++){row[i]=a;enumerate(i+1,a);}
}
int main(){
    enumerate(0,0);
    cout<<"planes="<<tested<<" inequality violations="<<violations
        <<" all with decorated C6="<<certified<<'\n';
    if(tested!=376992||violations!=certified)return 1;
}
