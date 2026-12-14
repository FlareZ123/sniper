// Reuse exact quotient algebra and support bounds from the previous checkpoint.
#define main prior_star_main
#include "StarSupport91.cpp"
#undef main

void cut4Leaf() {
    for(int j=0;j<4;j++) if(deg[j]<5||deg[j]%2==0)return;
    for(int s=1;s<8;s++)if(cut(s)<4)return;
    auto a=activeUpper();if(*min_element(a.begin(),a.end())<3)return;
    ++nvalid;assert((a==R{3,3,3,3}));
    bool ok=false;
    for(int z=1;z<4;z++) {
        vector<int>L;for(int i=1;i<4;i++)if(i!=z)L.push_back(i);
        int x=L[0],y=L[1];R g{0,1,1,1};g[z]=2;
        int m=edgeIndex(0,z),n=edgeIndex(x,y);
        if(gs!=vector<R>{g}||ps!=vector<int>{0})continue;
        if((mul[m]!=2&&mul[m]!=4)||(mul[n]!=3&&mul[n]!=5))continue;
        auto p=mul;p[m]=p[n]=0;
        if(all_of(p.begin(),p.end(),[](int k){return k==0;}))ok=true;
    }
    assert(ok);
}
void cut4Edges(U m,int j) {
    nodes[j]++;if(j==12){cut4Leaf();return;}
    int a=ep[j/2][0],b=ep[j/2][1];U t=m;
    for(int k=0;k<=5;k++){mul[j]=k;deg[a]+=k;deg[b]+=k;cut4Edges(t,j+1);deg[a]-=k;deg[b]-=k;t=canon(conv(t,fm[j]));if(!allowed(t,true))break;}mul[j]=0;
}
void cut4Rec(U m,int rem,int start) {
    if(!gs.empty()){ng++;if(rem%2==0){evenGroups++;cut4Edges(m,0);}}
    for(int i=start;i<(int)types.size();i++){auto g=types[i];if(mass(g)>rem)continue;for(int p=0;p<2;p++){
        U t=canon(conv(m,group(g,p)));if(!allowed(t,true))continue;
        for(int j=0;j<4;j++)deg[j]+=g[j];gs.push_back(g);ps.push_back(p);cut4Rec(t,rem-mass(g),i);ps.pop_back();gs.pop_back();
        for(int j=0;j<4;j++)deg[j]-=g[j];
    }}
}
void k4() {
    // Arbitrary local residue offsets b_i and baseline colors c_i.
    // For odd baseline parity, test only assignments flipping a single center.
    int n=0,all=0;
    for(int t=0;t<4096;t++){
        R b{},c{};int p=0;
        for(int i=0;i<4;i++){b[i]=(t>>(3*i))&3;c[i]=(t>>(3*i+2))&1;p^=(b[i]&1)^c[i];}
        if(!p)continue;
        n++;bool ok=false,one=false;
        for(int m=0;m<64;m++){
            R r=b;for(int j=0;j<6;j++)if(m>>j&1){r[ep[j][0]]++;r[ep[j][1]]++;}
            R f{},q{};for(int i=0;i<4;i++){f[i]=(r[i]&1)^c[i];q[i]=((r[i]>>1)&1)^c[i];}
            bool safe=true;for(auto e:ep)if(f[e[0]]!=f[e[1]]&&q[e[0]]!=q[e[1]])safe=false;
            if(safe){ok=true;if(mass(f)==1)one=true;}
        }
        assert(ok);all+=one;
    }
    cout<<"K4 odd types "<<n<<" single-center solved "<<all<<"\n";
    assert(n==2048);
}
int main(){init();for(int x=0;x<=2;x++)for(int y=0;y<=2;y++)for(int z=0;z<=2;z++)for(int w=0;w<=2;w++){
    R g{x,y,z,w};if(mass(g)>=4)types.push_back(g);}
    deg={3,1,1,1};cut4Rec(base,12,0);
    cout<<"cut4 exterior prefixes "<<ng<<" even "<<evenGroups<<" leaves "<<nodes[12]<<" failures "<<nvalid<<"\n";
    assert(ng==240&&evenGroups==198&&nodes[12]==7531&&nvalid==12);
    k4();cout<<"PASS\n";
}
