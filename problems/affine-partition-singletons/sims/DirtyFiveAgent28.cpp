// Exact dirty five-owner moment census. C++17, assertions enabled.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using W=uint64_t;using Pt=pair<int,int>;using V=vector<int>;using T=array<int,6>;constexpr U ALL=(1u<<17)-1;
int m(int x){x%=17;return x<0?x+17:x;}int pw[17][16],iv[17];U pull[1<<17];U rot(U u,int a){a=m(a);return ((u<<a)|(u>>(17-a)))&ALL;}int pop(U u){return __builtin_popcount(u);}int bit(U u){return __builtin_ctz(u);}struct Cap{U mask;bool extra;Cap take(int x) const {assert(mask&(1u<<x));if(x==0&&extra)return {mask,false};return {mask^(1u<<x),extra};}};
int enc(const T&v,int n){int a=0;for(int i=0;i<n;i++)a=17*a+v[i];return a;}T dec(int a,int n){T v{};for(int i=n-1;i>=0;i--){v[i]=a%17;a/=17;}return v;}int sc(int a,int n,int s){auto v=dec(a,n);for(int&x:v)x=m(x*s);return enc(v,n);}int interp(int a,int b,int n,int t,int u,int v){auto x=dec(a,n),y=dec(b,n);for(int j=0;j<n;j++)x[j]=m(x[j]+m(t-u)*iv[m(v-u)]*m(y[j]-x[j]));return enc(x,n);}
struct Record{int a,b,c,d,e;bool operator<(const Record&r)const{return tie(a,b,c,d,e)<tie(r.a,r.b,r.c,r.d,r.e);} };
struct Census{int l;T D{};W nodes=0,total=0;map<pair<int,int>,W>hist;set<Record> five,six,eight;int f[17]{},y0=0,y1=0;Census(int l):l(l){int j=0;for(int a=0;a<17&&j<6;a++)if(a!=0&&a!=16&&a!=m(-iv[l]))D[j++]=a;}
 T moment(const vector<Pt>&P,bool sign,int e,int cx=0,int cy=0){T z{};for(int j=0;j<6;j++){int a=D[j],s=0;for(auto [x,y]:P)s+=pw[m(y-cy-a*(x-cx))][e];if(sign)s-=pw[m(-cy+a*cx)][e];z[j]=m(s);}return z;}
 void leaf(bool sign){total++;vector<Pt>P;if(sign){P={{0,y0},{0,y1}};for(int x=1;x<17;x++)P.push_back({x,f[x]});}else for(int x=0;x<17;x++)P.push_back({x,f[x]});
  if(moment(P,sign,4)[0]){hist[{sign,4}]++;return;}
  T a=moment(P,sign,5),b=moment(P,sign,6);int ia=enc(a,2),ib=enc(b,3);int idx=ia?5:ib?6:8;
  if(idx==8){if(sign)abort();T d=moment(P,sign,8);if(!enc(d,5)){hist[{sign,16}]++;return;}assert(!enc(moment(P,sign,7),4));hist[{sign,8}]++;eight.insert({0,0,0,enc(d,5),0});return;}
  hist[{sign,idx}]++;
  if(idx==5){int j=0,k=1;while(!a[j])j++;while(k==j||!a[k])k++;assert(j<3&&k<3);int u=m(b[j]*iv[m(6*a[j])]),v=m(b[k]*iv[m(6*a[k])]);int cx=m((u-v)*iv[m(D[k]-D[j])]),cy=m(u+D[j]*cx);T bb=moment(P,sign,6,cx,cy),cc=moment(P,sign,7,cx,cy),dd=moment(P,sign,8,cx,cy),ee=moment(P,sign,9,cx,cy);assert(bb[j]==0&&bb[k]==0);five.insert({ia,enc(bb,3),enc(cc,4),enc(dd,5),enc(ee,6)});}
  else{T c=moment(P,sign,7);int j=0,k=1;while(!b[j])j++;while(k==j||!b[k])k++;assert(j<4&&k<4);int u=m(c[j]*iv[m(7*b[j])]),v=m(c[k]*iv[m(7*b[k])]);int cx=m((u-v)*iv[m(D[k]-D[j])]),cy=m(u+D[j]*cx);T cc=moment(P,sign,7,cx,cy),dd=moment(P,sign,8,cx,cy),ee=moment(P,sign,9,cx,cy);assert(cc[j]==0&&cc[k]==0);six.insert({0,ib,enc(cc,4),enc(dd,5),enc(ee,6)});}
 }
 void run(bool sign){for(U u=0;u<=ALL;u++){U v=0;for(U t=u;t;t&=t-1)v|=1u<<m(iv[l]*bit(t));pull[u]=v;}
 function<void(U,Cap,Cap,Cap)> rec=[&](U xs,Cap ys,Cap zs,Cap ws){nodes++;if(!xs){assert(!(ys.mask|zs.mask|ws.mask));leaf(sign);return;}int x=-1,best=18;U mb=0;for(U t=xs;t;t&=t-1){int a=bit(t);U c=ys.mask&rot(zs.mask,m(-a))&pull[rot(ws.mask,m(-a))];int b=pop(c);if(b<best){best=b;x=a;mb=c;if(b<=1)break;}}if(!best)return;xs^=1u<<x;for(U t=mb;t;t&=t-1){int y=bit(t);f[x]=y;rec(xs,ys.take(y),zs.take(m(x+y)),ws.take(m(x+l*y)));}};
 if(!sign){f[0]=0;Cap c={ALL^1u,false};rec(ALL^1u,c,c,c);}else for(y0=1;y0<17;y0++)for(y1=y0+1;y1<17;y1++){Cap c={ALL,true};rec(ALL^1u,c.take(y0).take(y1),c.take(y0).take(y1),c.take(m(l*y0)).take(m(l*y1)));}}
};
vector<U> lowsets(){set<U> rem;for(U u=0;u<=ALL;u++)if(pop(u)==5)rem.insert(u);vector<U>out;while(!rem.empty()){U z=*rem.begin();out.push_back(z);for(int a=1;a<17;a++)for(int b=0;b<17;b++){U w=0;for(U t=z;t;t&=t-1)w|=1u<<m(a*bit(t)+b);rem.erase(w);}}assert(out.size()==25);return out;}
int main(){for(int a=0;a<17;a++){pw[a][0]=1;for(int e=1;e<16;e++)pw[a][e]=m(a*pw[a][e-1]);for(int b=1;b<17;b++)if(m(a*b)==1)iv[a]=b;}auto zs=lowsets();
 for(int l:{2,3,4}){Census c(l);c.run(false);c.run(true);cout<<"LAMBDA "<<l<<" total "<<c.total<<" nodes "<<c.nodes<<" five "<<c.five.size()<<" six "<<c.six.size()<<" eight "<<c.eight.size()<<endl;for(auto [k,v]:c.hist)cout<<" hist "<<k.first<<","<<k.second<<":"<<v;cout<<endl;
  map<int,map<int,vector<Record>>>F;set<int>G={0};for(auto r:c.five)F[r.a][r.b].push_back(r);for(auto r:c.six)G.insert(r.b);
  ofstream out("five-records-"+to_string(l)+".txt");for(auto r:c.five)out<<5<<" "<<r.a<<" "<<r.b<<" "<<r.c<<" "<<r.d<<" "<<r.e<<"\n";for(auto r:c.eight)out<<8<<" "<<r.a<<" "<<r.b<<" "<<r.c<<" "<<r.d<<" "<<r.e<<"\n";for(auto r:c.six)out<<6<<" "<<r.a<<" "<<r.b<<" "<<r.c<<" "<<r.d<<" "<<r.e<<"\n";
  W f6tests=0,f6hit=0,f7tests=0,f7hit=0,gtests=0,ghit=0;set<array<int,5>>Gprofiles;
  for(U z:zs){int R[17],ir[17];V all;for(int t=0;t<17;t++){R[t]=1;for(U v=z;v;v&=v-1)R[t]=m(R[t]*(t-bit(v)));ir[t]=iv[R[t]];if(R[t])all.push_back(t);}assert(all.size()==12);
   for(int heavy:all){V times;for(int t:all)if(t!=heavy)times.push_back(t);
    for(auto&[C,M0]:F){bool ok=true;for(int t:times)if(!F.count(sc(C,2,R[t]))){ok=false;break;}if(!ok)continue;
     auto at=[&](int t)->const map<int,vector<Record>>&{return F.at(sc(C,2,R[t]));};V order=times;sort(order.begin(),order.end(),[&](int t,int u){return at(t).size()<at(u).size();});int u=order[0],v=order[1];
     for(auto&[bu,ru]:at(u))for(auto&[bv,rv]:at(v)){f6tests++;int a=sc(bu,3,ir[u]),b=sc(bv,3,ir[v]);auto k6=[&](int t){return sc(interp(a,b,3,t,u,v),3,R[t]);};bool pass=true;for(int t:times)if(!at(t).count(k6(t))){pass=false;break;}if(!pass)continue;f6hit++;
      auto choices=[&](int t)->const vector<Record>&{return at(t).at(k6(t));};V ord=times;sort(ord.begin(),ord.end(),[&](int t,int w){return choices(t).size()<choices(w).size();});int p=ord[0],q=ord[1],r=ord[2];int L[17][3];for(int t:times){int ts[]={p,q,r};for(int j=0;j<3;j++){L[t][j]=1;for(int k=0;k<3;k++)if(j!=k)L[t][j]=m(L[t][j]*m(t-ts[k])*iv[m(ts[j]-ts[k])]);}}
      set<int>A,B,D;for(auto x:choices(p))A.insert(sc(x.c,4,ir[p]));for(auto x:choices(q))B.insert(sc(x.c,4,ir[q]));for(auto x:choices(r))D.insert(sc(x.c,4,ir[r]));
      for(int aa:A)for(int bb:B)for(int dd:D){f7tests++;auto x=dec(aa,4),y=dec(bb,4),w=dec(dd,4);bool good=true;for(int t:times){T h{};for(int j=0;j<4;j++)h[j]=m(R[t]*m(x[j]*L[t][0]+y[j]*L[t][1]+w[j]*L[t][2]));int key=enc(h,4);bool found=false;for(auto rr:choices(t))if(rr.c==key){found=true;break;}if(!found){good=false;break;}}if(good)f7hit++;}
     }
    }
    int u=times[0],v=times[1];for(int a:G)for(int b:G){if(!a&&!b)continue;gtests++;int au=sc(a,3,ir[u]),bv=sc(b,3,ir[v]);bool ok=true;for(int t:times)if(!G.count(sc(interp(au,bv,3,t,u,v),3,R[t]))){ok=false;break;}if(ok){ghit++;Gprofiles.insert({(int)z,heavy,interp(au,bv,3,0,u,v),interp(au,bv,3,1,u,v),0});}}
   }
  }
  cout<<"RESULT F5 "<<f6tests<<" "<<f6hit<<" F7 "<<f7tests<<" "<<f7hit<<" F6 "<<gtests<<" "<<ghit<<endl;assert(!f7hit);assert(ghit==(l==2?1920:l==3?3840:1536));ofstream g("five-gprofiles-"+to_string(l)+".txt");for(auto p:Gprofiles){for(int x:p)g<<x<<" ";g<<"\n";}
 }
}
