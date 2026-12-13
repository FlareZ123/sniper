#!/usr/bin/env python3
"""Deterministic source-to-source patch of A106's pinned FanoWeighted106.cpp.
Modes 1..7 retain the original tests. 8 uses exact star budget/diagonal
costs; 9 additionally subtracts cross-block overlap slack (singleton lower
bounds for all selected pairs and selected-to-future pairs); 10 strengthens
selected-pair slack with all nonstar subset bounds.
"""
import hashlib,sys
src=open(sys.argv[1],'rb').read()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='c52126debcb594252ff34d5250a6b9ac12f6b09d'
s=src.decode()
def rep(a,b,n=1):
 global s
 assert s.count(a)==n,(a,s.count(a),n)
 s=s.replace(a,b)
rep('int nt=0, floorI=479;','int nt=0, floorI=479;\nint mode=1; int collision_offsets[6]={212,278,-112,-46,-42,24};')
rep('int mode=1;int rootlo=0','int rootlo=0')
rep('maxa=max(maxa,a);wcost','if(mode<8||z)maxa=max(maxa,a);wcost')
rep('int wp=wcost-maxa+1;','int wp=wcost-(mode>=8&&star[t][t]?0:maxa-1);')
rep('wc+=a*(a-1)/2;maxa=max(maxa,a);ms','wc+=a*(a-1)/2;if(mode<8||z)maxa=max(maxa,a);ms')
rep('int wp=wc-maxa+1,cc[6]','int wp=wc-(mode>=8&&star[t][t]?0:maxa-1),cc[6]')
rep('const int offsets[6]={212,278,-112,-46,-42,24};','const int* offsets=collision_offsets;',2)
rep('array<int,6> mincost(const State&s)',r'''// Scalar min-superadditivity defect at nonstar colors. If x,y have full
// coordinate difference D and mixed difference m, the extra overlap is
// distance(m,[min(0,D),max(0,D)]). All word ranges are safe outer bounds.
int xslack(int a,int b,bool subsets=false){
 const auto&x=v[a];const auto&y=v[b];int plus=0,minus=0;
 if(!subsets){for(int z=1;z<7;z++){int d=x.h[z]-y.h[z],u=1<<z;
   plus+=max(0,int(x.minm[u])-int(y.maxm[u])-max(0,d));
   minus+=max(0,int(y.minm[u])-int(x.maxm[u])-max(0,-d));}return plus+minus;}
 int pd[128]={},nd[128]={};
 for(int u=2;u<128;u+=2){int z=__builtin_ctz((unsigned)u),r=u^(1<<z),d=x.h[z]-y.h[z];
   pd[u]=pd[r]+max(0,d);nd[u]=nd[r]+max(0,-d);
   plus=max(plus,int(x.minm[u])-int(y.maxm[u])-pd[u]);
   minus=max(minus,int(y.minm[u])-int(x.maxm[u])-nd[u]);}
 return plus+minus;
}
int selx(const State&s){if(mode<9)return 0;int x=0;for(int i=0;i<(int)s.sel.size();i++)for(int j=0;j<i;j++)x+=xslack(s.sel[i],s.sel[j],mode>=10);return x;}
array<int,6> mincost(const State&s)''')
rep('int upper=s.I+9*k*(k-1)/2;int bound[7];fill(bound,bound+7,upper);','int upper=s.I+9*k*(k-1)/2;int bound[7];fill(bound,bound+7,upper);int xs=selx(s);for(int c=0;c<6;c++)bound[c]-=xs;')
rep('int score=0;for(int j:s.sel)score+=ov(v[id].h,v[j].h);for(int c=0;c<7;c++){int val=score-(c==6?0:v[id].cost[c]);','int score=0,cross=0;for(int j:s.sel){score+=ov(v[id].h,v[j].h);if(mode>=9)cross+=xslack(id,j);}for(int c=0;c<7;c++){int val=score-(c==6?0:v[id].cost[c]+cross);')
rep('int id=oc.first[j],t=v[id].t,score=0;tm|=1<<t;for(int z:s.sel)score+=ov(v[id].h,v[z].h);for(int c=0;c<7;c++)mx[t][c]=max(mx[t][c],score-(c==6?0:v[id].cost[c]));','int id=oc.first[j],t=v[id].t,score=0,cross=0;tm|=1<<t;for(int z:s.sel){score+=ov(v[id].h,v[z].h);if(mode>=9)cross+=xslack(id,z);}for(int c=0;c<7;c++)mx[t][c]=max(mx[t][c],score-(c==6?0:v[id].cost[c]+cross));')
rep('if(upper+z[c]<offsets[c]+selcost[c])','if(upper+z[c]-selx(s)<offsets[c]+selcost[c])')
rep('int main(int argc,char**argv)',r'''void exact_star_budget(){
 int I0=0,W0=0,J0=0,P0=0,T0=0,l0=0,e0=0;
 for(int t=0;t<nt;t++){
   int n=quota0[t],m=pop(mask0[t]);P0+=n*(m>0);T0+=n*(m==3);W0+=n*starDeg[t]*(starDeg[t]-1)/2;
   l0+=n*star[t][t];I0+=n*(n-1)/2*s0[t];J0+=n*(n-1)/2*m;
   for(int u=0;u<t;u++){int nn=n*quota0[u];I0+=nn*min(s0[t],s0[u]);J0+=nn*min(m,pop(mask0[u]));e0+=nn*star[t][u];}
 }
 int b0=2-T0,a0=P0-8;assert(b0>=0&&b0<=2&&a0>=0&&a0<=2*b0);
 int d0=6*a0+a0*a0-a0*b0+b0*b0;assert(J0==30+d0);
 int mixed=180+2-b0;int common=I0-W0;
 collision_offsets[0]=common+mixed;collision_offsets[2]=common-96-6*P0+T0;collision_offsets[4]=common-36-5*P0+3*T0;
 for(int c=0;c<6;c+=2)collision_offsets[c+1]=collision_offsets[c]+66-e0;
 vector<int>D,E;for(int z=1;z<7;z++)for(int r=0;r<12;r++){D.push_back(r);for(int u=r+1;u<12;u++)E.push_back(r+u);}sort(D.begin(),D.end());sort(E.begin(),E.end());
 floorI=max(floorI,I0+mixed+accumulate(D.begin(),D.begin()+12-l0,0)+accumulate(E.begin(),E.begin()+66-e0,0));
 cerr<<"STAR I0="<<I0<<" J0="<<J0<<" W0="<<W0<<" l0="<<l0<<" e0="<<e0<<" floor="<<floorI<<" offsets=";for(int c:collision_offsets)cerr<<c<<",";cerr<<"\n";
}
int main(int argc,char**argv)''')
rep('if(argc>5)nodecap=atoll(argv[5]);init();','if(argc>5)nodecap=atoll(argv[5]);if(mode>=8)exact_star_budget();init();')
open(sys.argv[2],'w').write(s)
