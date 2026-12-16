// Exact all-size one-cell summary test for b=6..11; reuses pinned Agent66 rule.
#define main plus66_main
#include "plus-small-agent66.cpp"
#undef main
struct Ans{bool ok;int ply;V hist;};
Ans run(int p,int q,int hot,int farhaz){
 V x={opening(),second(p)},o={p,q},near,hist={x[0],p,x[1],q};
 for(int v:o)if(in(v,B))near.push_back(v);
 auto line=line_of({x,near,{}},hot);
 if(!line)return {false,0,hist};
 for(int k=0;k<36;++k){
  auto w=threats(x,near,R);if(!w.empty())return {true,int(2*x.size()+1),hist};
  int m=-1;auto t=threats(near,x,B);if(!t.empty())m=t[0];else for(int v:*line)if(!has(x,v)){m=v;break;}
  if(!in(m,R)||!empty(x,o,m))return {false,0,hist};
  x.push_back(m);hist.push_back(m);
  auto ot=threats(o,x,N);if(!ot.empty()){hist.push_back(ot[0]);return {false,0,hist};}
  auto xt=threats(x,o,R);if(xt.empty())return {false,0,hist};
  if(xt.size()>=2)return {true,int(2*x.size()+1),hist};
  if(xt[0]==farhaz)return {false,0,hist};
  o.push_back(xt[0]);near.push_back(xt[0]);hist.push_back(xt[0]);
 }
 return {false,0,hist};
}
long long cases=0,failmin=0,failany=0,failnone=0,multiple=0;int mp=0,mpany=0;
void test(int p,int q,int farhaz=-1){
 V x={opening(),second(p)};if(p==q||has(x,p)||has(x,q))return;
 V h;
 if(!in(p,B)||!in(q,B)){
  auto &z=tab[p][q];
  for(int j=0;j<z.n;++j)for(int w:{z.z[j].first,z.z[j].second})if(in(w,R))h.push_back(w);
  sort(h.begin(),h.end());h.erase(unique(h.begin(),h.end()),h.end());
 }
 if(farhaz>=0)assert(h==V{farhaz});
 ++cases;if(h.size()>1)++multiple;
 V opts=h;if(opts.empty())opts={-1};
 Ans a=run(p,q,opts[0],farhaz);
 if(!a.ok){++failmin;if(failmin<=3){cout<<"MINFAIL b="<<B<<" p=";print_cell(p);cout<<" q=";print_cell(q);cout<<" hot=";print_cell(opts[0]);cout<<" hist=";for(int z:a.hist)print_cell(z);cout<<"\n";}}
 else mp=max(mp,a.ply);
 bool any=a.ok;int minply=a.ok?a.ply:99;
 for(int hot:opts)if(hot!=opts[0]){auto z=run(p,q,hot,farhaz);if(z.ok){any=true;minply=min(minply,z.ply);}}
 if(!any){++failany;if(h.empty())++failnone;if(failany<=3){cout<<"ANYFAIL b="<<B<<" p=";print_cell(p);cout<<" q=";print_cell(q);cout<<" hot set=";for(int z:h)print_cell(z);cout<<" hist=";for(int z:a.hist)print_cell(z);cout<<"\n";}}
 else mpany=max(mpany,minply);
}
int main(int argc,char**argv){
 init(); B=argc>1?stoi(argv[1]):8;assert(B>=6&&B<=11);
 constexpr int K=11;
 V inside;for(int a=0;a<K;++a)for(int b=0;b<K;++b)inside.push_back(cell(a,b));
 for(int p:inside)for(int q:inside)test(p,q);
 int f1=cell(22,22),f2=cell(22,21);
 for(int p:inside){test(p,f2);test(f1,p);}test(f1,f2);
 // Both beyond B11: one representative per unique hazard.
 for(int h:region){int a=row(h),b=col(h),d=11;test(cell(a+d,b),cell(a,b+d),h);}
 // One inside B11, one outside: preserve full near point and unique hazard.
 for(int a=0;a<R;++a)for(int b=0;b<R;++b)for(int w=0;w<K;++w){int d=w-b;if(d<=0||a+d<K)continue;int p=cell(a,w),q=cell(a+d,w),h=cell(a,b);test(p,q,h);test(q,p,h);p=cell(w,a);q=cell(w,a+d);h=cell(b,a);test(p,q,h);test(q,p,h);}
 cout<<"RESULT b="<<B<<" cases="<<cases<<" multi="<<multiple<<" failmin="<<failmin<<" failany="<<failany<<" failnone="<<failnone<<" maxply_min="<<mp<<" maxply_any="<<mpany<<"\n";
}
