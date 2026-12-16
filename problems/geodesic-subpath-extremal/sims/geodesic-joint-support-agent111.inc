// Joint affine / compatible-pair envelopes layered over A4's exact support profiles.
using Joint=array<I,3>; // C, E=C+D, H
bool jdominates(Joint x,Joint y){return x[0]>=y[0]&&x[1]>=y[1]&&x[2]>=y[2];}
vector<Joint> jprune(vector<Joint>&cand){
 sort(cand.begin(),cand.end(),greater<Joint>());
 cand.erase(unique(cand.begin(),cand.end()),cand.end());
 vector<I> es;for(auto x:cand)es.push_back(x[1]);
 sort(es.begin(),es.end(),greater<I>());es.erase(unique(es.begin(),es.end()),es.end());
 vector<int> tree(es.size()+1,-1);vector<Joint> ans;
 for(int k=0;k<(int)cand.size();k++){auto x=cand[k];int r=lower_bound(es.begin(),es.end(),x[1],greater<I>())-es.begin()+1,best=-1;
  for(int z=r;z;z-=z&-z){int i=tree[z];if(i>=0&&(best<0||cand[i][2]>cand[best][2]))best=i;}
  if(best>=0&&cand[best][2]>=x[2]){assert(jdominates(cand[best],x));continue;}
  ans.push_back(x);for(int z=r;z<(int)tree.size();z+=z&-z)if(tree[z]<0||cand[tree[z]][2]<x[2])tree[z]=k;
 }
 return ans;
}
Joint jadvance(Joint x,int a,int b,int m,bool rows,bool cols){
 I c=x[0],d=x[1]-c,h=x[2];int u=max(0,m-a+1);
 // The one-active-arm count is a continuation of an indicator vector
 // on at most m exclusive next vertices; all b ones have minimum one.
 I H=1+m*(c+d)-(m==b?d:0)+(m*m/4)*h;
 I C=1+(b-m)*c+(b-1-u)*d,D=m*c+u*d,C2=C,D2=D;
 if(rows&&cols){C2=1+c;D2=(b-2)*c+(b-1)*d;}
 else if(cols){C2=1+(b-1)*c+(b-2)*d;D2=d;}
 else if(rows){C2=1;D2=b*c+(b-1)*d;}
 if(C2<=C&&C2+D2<=C+D){C=C2;D=D2;}
 assert(C>0&&D>=0);return {C,C+D,H};
}
// INSERT METHODS

 vector<vector<Joint>> jenv;
 vector<vector<Pair>> jEH;
 void buildenv(I d0,I d1,bool feedback){
  jenv.assign(cut.size(),{});jEH.assign(cut.size(),{});
  for(int i=p;i>=0;i--)for(int j=q;j>=0;j--)for(int h=0;h<2;h++)for(int a=1;a<=(h?j:i);a++){
   int idx=id(i,j,h,a);auto&z=jenv[idx];int s=i+j;
   if(s==n){z={{1,1,1}};}
   else{
    vector<Joint> cand;auto&C=cut[idx];
    for(int b=1;b<(int)C.size();b++){
     int ni=i+(h?b:0),nj=j+(h?0:b);const auto&next=jenv[id(ni,nj,1-h,b)];if(next.empty())continue;
     auto[rows,cols]=fails(i,j,h,a,b,d0,d1,feedback);bool inc=C[b];
     if((rows||cols||inc)&&a==1)continue;if(cols&&b==1)continue;
     int lo=min(b,max({int(inc),rows?b:0,cols?a:0})),hi=min(b,(a-1)*b);
     for(auto x:next)for(int m=lo;m<=hi;m++)cand.push_back(jadvance(x,a,b,m,rows,cols));
    }
    z=jprune(cand);
   }
   vector<Pair> eh;for(auto x:z)eh.emplace_back(x[1],x[2]);sort(eh.begin(),eh.end(),greater<Pair>());I best=-1;
   for(auto[e,h]:eh)if(h>best){best=h;jEH[idx].emplace_back(e,h);}
  }
 }
 I jointcap(int idx,I S,I l,I Q,I lq,I W,I P,I preR,I preJ,I cap,I gap){
  I ans=0;for(auto x:jenv[idx]){I c=x[0],d=x[1]-c,R=min(cap,preR+c*S+d*(S-l));if(R<=ans)continue;
   if(preJ+c*Q+d*(Q-lq)+W*min(P,x[2])>=gap)ans=R;
  }return ans;
 }
 I jointclique(int idx,const vector<JType>&ts,const vector<int>&g,int width,bool need,bool later,I P,I Pminus,I preR,I preJ,I cap,I gap){
  I best=0;I maxf=0;for(auto t:ts)maxf=max(maxf,I(t.f));
  for(auto[A,H]:jEH[idx]){
   I B=min(P,H),Bm=min(Pminus,H),root=min(cap,preR+width*A*maxf);if(root<=best)continue;
   auto opt=[&](I X,I Y){if(!need)return cliquemax(ts,width,A,X,Y,Y*B);return connmax(ts,g,width,A,X,Y,Y*B,Y*Bm,later);};
   I J=opt(0,1);if(J<0||preJ+J<gap)continue;
   for(auto[den,num]:vector<pair<int,int>>{{4,1},{2,1},{1,1},{1,2},{1,4}}){
    I val=den*preR+num*(preJ-gap)+opt(den,num);if(val<0){root=0;break;}root=min(root,val/den);if(root<=best)break;
   }best=max(best,root);if(best==cap)break;
  }return best;
 }
